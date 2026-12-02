---
title: 用 SimpleFetch 开发小米手环加密便签：从 Vela、Go 到 Kubernetes
slug: simplefetch-encrypted-notes-development
date_published: 2026-12-02T14:00:00.000Z
date_updated: 2026-12-02T14:00:00.000Z
tags: ['IoT', '小米手环', 'Vela', 'AstroBox', 'SimpleFetch', 'Go', 'Kubernetes', '加密']
---

这篇文章记录一个小米手环加密便签的开发方案：手表负责本地解密和展示；手机上的 AstroBox
只运行通用的 [SimpleFetch](https://github.com/B4QAQ/SimpleFetch-AstroBoxV2-Plugins) 插件，透明代理 HTTPS；Go 服务端保存密文并提供管理页面。它不需要为业务再维护一个手机插件。

## 效果与体验

下图是手表端界面示意图，不是包含真实便签内容的真机截图。实际界面采用同样的深色卡片布局：
打开应用时立即同步，停留在前台时每 5 秒检查一次更新；没有变更时不会重复传输完整数据。

![加密便签手表端界面示意](watch-notes-ui-concept.png)

用户在服务端管理页面新增、编辑或删除便签后，预期链路如下：

```text
浏览器管理页保存便签
        │
        ▼
Go 服务端重新加密并更新 revision
        │
        ▼
手表下一次轮询 / 前台唤醒
        │
        ▼
SimpleFetch 代理 HTTPS 请求
        │
        ▼
手表收到密文集合，在本地 AES-CCM 解密并刷新 UI
```

在 AstroBox、SimpleFetch 和手表的 Interconnect 连接保持正常时，网页保存到手表显示通常在 5 秒内完成。
如果 iOS 完全终止 AstroBox，后台桥接会暂停；重新打开 AstroBox 和 SimpleFetch 后，手表会在下一次握手时恢复同步。

## 先把开发环境配好

项目由三个边界清晰的部分组成：

| 位置 | 组件 | 责任 |
| --- | --- | --- |
| 服务端 | Go | 密文存储、管理网页、JWT、revision 同步接口 |
| 手机 | SimpleFetch AstroBox 插件 | Interconnect 与 HTTPS 的透明代理 |
| 手表 | Vela Quick App | AES-CCM 解密、本地缓存、UI 与轮询 |

源码仓库：<https://github.com/zgfh/xiaomi-watch-diy>。其中 `watch-app/src/common/runtime-key.js` 是生产密钥注入文件，已被 Git 忽略；仓库只保留 `runtime-key.example.js`，不要把真实 key 提交进 Git。

### 1. 启动 Go 服务端

服务端需要一个 32 字节的 Base64 AES key 与 JWT 配置。以下仅展示变量名称，真实值应来自受控 Secret：

```bash
cd server
cp .env.example .env

# 编辑 .env 后加载环境变量
set -a
source .env
set +a
go run ./cmd/server
```

服务端开发验证：

```bash
cd server
go test ./...
```

管理入口是 `/admin`。它用既有 JWT 用户名和密码登录，页面里的 token 只保存在当前标签页内存中；新增或编辑时，由服务端加密、验证并只将密文信封落盘。

### 2. 安装并连接 SimpleFetch

在 AstroBox 本地安装 SimpleFetch 的 `.abp` 后，选择手表上的应用包名：

```text
com.daozzg.securebox
```

点击“连接”。手表端也会主动发起握手，因此从手机端连接或从手表端打开应用都能建立通道。

SimpleFetch 的价值在于把网络能力变成通用桥接：手表发起请求，手机执行真实 HTTPS，再把响应通过 Interconnect 返回。手机插件不需要知道“便签”、JWT 或 AES key 的业务含义。

### 3. 构建手表 RPK

生产 RPK 必须先在受控环境注入服务端当前 key，再构建：

```bash
cd watch-app
./scripts/configure-runtime-key.sh /path/to/server.env https://xiaomi-watch.s.daozzg.com
npm ci
npm test
npm run build
```

构建后检查 `src/manifest.json`：包名应保持 `com.daozzg.securebox`，每次发布递增 `versionCode`。
如果包名或签名变化，AstroBox/SimpleFetch 可能无法把消息路由到已安装的快应用。

## 手表端：把 SimpleFetch 接成一个小型 HTTP Client

SimpleFetch 协议有三组关键消息：

| 用途 | 消息 |
| --- | --- |
| 建立通道 | `SF_HANDSHAKE` / `SF_HANDSHAKE_ACK` |
| 保活 | `SF_PING` / `SF_PONG` |
| HTTP 代理 | `SF_REQUEST` / `SF_RESPONSE` |

手表通过 `@system.interconnect` 获取连接实例。收到 `SF_HANDSHAKE` 时回复 ACK；主动连接时发送 handshake，收到 ACK 后启动 10 秒心跳。请求响应使用唯一 ID 关联，SimpleFetch 对大响应进行 Base64 分片，所以客户端必须按 `chunk` 与 `totalChunks` 重组后再解析 JSON。

核心请求的形态如下：

```js
await client.request({
  url: serverUrl + '/v1/sync?since=' + revision,
  method: 'GET',
  headers: { Accept: 'application/json' },
  timeout: 12000
})
```

快应用前台启动一个 5 秒定时器；`onShow` 也会马上发起同步，`onHide` 和 `onDestroy` 停止定时器。
这样可以避免息屏期间 JavaScript timer 被系统挂起后，唤醒时还要等待下一个周期。

## revision：及时同步但不浪费蓝牙流量

每次写入密文存储，服务端通过文件修改时间生成一个 revision。同步请求带上当前 revision：

```text
GET /v1/sync?since=1796135092513
```

两种响应：

- revision 未变化：`204 No Content`；不传输密文。
- revision 已变化：`200 OK`，返回 `{ v, revision, items }`，`items` 是所有密文信封。

这种设计比“每 5 秒下载全部便签”更适合 BLE 转发：空轮询只需要一次很小的 HTTP 状态响应，只有管理页面真正改动后才同步密文集合。

## 加密边界

密文信封使用 AES-256-CCM，nonce 为 12 字节，认证 tag 为 16 字节：

```json
{
  "version": 1,
  "id": "note-id",
  "kid": "key-version",
  "nonce": "base64(12 bytes)",
  "ciphertext": "base64(ciphertext)",
  "tag": "base64(16 bytes)"
}
```

附加认证数据固定为 `v1|<id>|<kid>`。密文在服务端存储、经 HTTPS 传给手机，再经 Interconnect
传给手表；SimpleFetch 不能解密。明文只在两个地方出现：服务端管理 API 做合法性验证时，以及手表端展示时。

这里仍应正确配置 HTTPS。业务加密保护便签正文，不能隐藏域名、连接时间、响应大小等传输元数据，也不能替代 TLS 对服务器身份的认证。

## 容器化上线

服务端不使用 systemd，而是运行在 Kubernetes 容器中。部署资源在 GitOps 仓库：

```text
0-project/xiaomi-watch-diy/deployment.yaml
0-project/xiaomi-watch-diy/secret.yaml
0-project/frpc/home-frpc.yaml
```

当前容器使用 host network 监听 `32114`，既有 `home-frpc` 将
`xiaomi-watch.s.daozzg.com` 转发到该端口。Secret 通过 `gitops-vault` 保存占位符，生产 AES key
与 JWT secret 不出现在 Git YAML 中。

一次发布的检查清单：

1. 执行 `go test ./...` 与 `npm test`。
2. 在受控环境构建生产 RPK，核对包名、版本和 SHA-256。
3. 构建新的服务端容器，更新 GitOps Deployment 镜像标签并等待 rollout 完成。
4. 将新 RPK/ABP 放入运行时下载目录，归档旧版本。
5. 验证 `/healthz`、`/admin`、`/v1/sync`、`/download`；带当前 revision 请求 `/v1/sync` 应返回 204。
6. 用真机验证 SimpleFetch 握手、管理页编辑后手表更新、以及断线重连。

## CI 做什么，不做什么

GitHub Actions 会运行 Go 与 Node 测试，构建服务端二进制，并生成 RPK Artifact。为了不把生产 key
带进 GitHub，CI 使用 `runtime-key.example.js` 生成的仅验证构建包。它证明工程可以编译，**不能**替代使用生产 key 构建的安装包。

## 参考

- [SimpleFetch-AstroBoxV2-Plugins](https://github.com/B4QAQ/SimpleFetch-AstroBoxV2-Plugins)：手机端桥接插件与协议。
- [ResonaUI](https://github.com/B4QAQ/ResonaUI)：Vela 侧握手、心跳和分片响应的参考实现。
- [Xiaomi Watch DIY 源码](https://github.com/zgfh/xiaomi-watch-diy)：本文对应的服务端、手表端和 CI 配置。
