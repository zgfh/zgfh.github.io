---
title: GitOps 加密方案：让密钥安全进入 Git，也能顺畅自动发布
slug: gitops-sops-age
date_published: 2026-12-02T00:00:00.000Z
date_updated: 2026-12-02T00:00:00.000Z
tags: ["GitOps", "SOPS", "Age", "Argo CD", "密钥管理"]
---

GitOps 的价值，在于把变更变成可审计、可回滚、可协作的 Git 提交；但数据库密码、Webhook Token、TLS 私钥一旦以明文出现，Git 又会成为长期泄漏面。

本文推荐一套适合大多数 Kubernetes 团队的起步方案：**SOPS + Age + Argo CD + KSOPS**。它遵循一个简单边界：**密文可以进 Git，解密能力只留在受控终端和集群内**。不必先建设 Vault，也不会牺牲 GitOps 的评审与回滚体验。

![SOPS + Age GitOps 加密流程](./gitops-sops-age-flow.svg)

> 上图是实际发布时的目标状态：PR 中只出现密文变更；Argo CD 的 repo-server 在渲染阶段短暂解密，向 Kubernetes API 提交资源。明文不应落入 Git、CI 日志或制品仓库。

## 先给结论：什么时候选它

| 场景 | 推荐方案 | 原因 |
| --- | --- | --- |
| 小到中型团队、Kubernetes 为主、希望快速落地 | **SOPS + Age + KSOPS** | 组件少、成本低，密文与应用清单一起评审和回滚 |
| 已有 AWS/GCP/Azure KMS，强调审计和集中撤权 | **SOPS + 云 KMS** | 不再分发 Age 私钥，可用云 IAM 控制解密权限 |
| 密钥来自数据库、云账号或 SaaS，且需自动轮换 | **External Secrets + 外部密钥库** | 集群按需读取源头，Git 不保存密文内容 |
| 已投入 Vault 并需要动态凭证 | **Vault + External Secrets / Agent** | 适合复杂权限、短期凭证与跨平台场景 |

SOPS + Age 不是“把所有密钥都塞进 Git”的理由。它更适合**随部署版本变化的静态配置密钥**，例如应用密码、第三方 API Token、私有镜像拉取凭证。数据库动态账号、云临时令牌等应交给专门的密钥服务。

## 方案带来的体验

- **代码评审不再被密钥阻塞**：资源名称、命名空间、标签和非敏感配置仍保持可读；真正敏感的值变为密文。
- **回滚与发布一致**：回退一个 Git commit，就能回到对应版本的密文配置，无需额外导出/导入。
- **最小化解密面**：开发者只在需要时取得个人私钥；生产解密私钥只挂载给 Argo CD 的渲染组件。
- **迁移成本低**：从一个 `Secret` 开始，不需要一次性替换所有部署方式。

这也是它最值得推广的地方：安全控制不再是发布流程之外的一套手工操作，而是团队日常 GitOps 流程的一部分。

## 五分钟跑通：加密一个 Kubernetes Secret

### 1. 生成 Age 密钥对

```bash
# macOS 示例；Linux 请使用发行版包管理器或官方发行包安装 age 和 sops
brew install age sops

# 私钥文件只应保存在受控位置，切勿提交 Git
age-keygen -o ~/.config/sops/age/keys.txt
```

命令会输出 `age1...` 公钥。公钥可以写进仓库的 `.sops.yaml`；私钥必须进入密码管理器或其他受控存储，并准备离线恢复副本。

### 2. 为仓库写加密规则

以下规则让 Secret 的结构保持可读，只加密 `data` 与 `stringData`。这样 PR 仍能看清资源类型、名称与目标命名空间。

```yaml
# .sops.yaml
creation_rules:
  - path_regex: .*.sops.yaml$
    encrypted_regex: '^(data|stringData)$'
    age: age1replace-with-your-team-public-key
```

> 不要按 `password`、`token` 这类字段名猜测敏感性。对 Kubernetes `Secret`，加密整个 `data` / `stringData` 映射更稳妥，能避免新字段漏加密。

### 3. 写清单并原地加密

```yaml
# secret.sops.yaml（加密前）
apiVersion: v1
kind: Secret
metadata:
  name: payment-api
  namespace: production
type: Opaque
stringData:
  API_TOKEN: replace-me
  DB_PASSWORD: replace-me
```

```bash
sops --encrypt --in-place secret.sops.yaml
git add .sops.yaml secret.sops.yaml
git diff --cached
```

加密后，`stringData` 会以 `ENC[...]` 形式存储，并附带 `sops` 元数据。此时才应提交。提交前建议在 CI 加一条防线：使用 secret scanner 检查明文密码、私钥和 Token，避免有人绕开 SOPS 规则。

## 接入 Argo CD：推荐 Kustomize + KSOPS

对于 Kustomize 清单，KSOPS 能在构建阶段解密 SOPS 文件，再交给 Argo CD 同步。下面是最小目录结构：

```text
apps/payment/overlays/production/
├── .sops.yaml
├── kustomization.yaml
├── deployment.yaml
├── ksops-generator.yaml
└── secret.sops.yaml
```

`ksops-generator.yaml` 引用加密文件：

```yaml
apiVersion: viaduct.ai/v1
kind: ksops
metadata:
  name: payment-secrets
  annotations:
    config.kubernetes.io/function: |
      exec:
        path: ksops
files:
  - ./secret.sops.yaml
```

并将它加入 `kustomization.yaml`：

```yaml
apiVersion: kustomize.config.k8s.io/v1beta1
kind: Kustomization
generators:
  - ksops-generator.yaml
resources:
  - deployment.yaml
```

### 将生产私钥交给 repo-server

私钥要作为 Kubernetes Secret 保存于 Argo CD 所在命名空间，再以只读卷挂载到 `argocd-repo-server`（或使用 Helm values 配置同等挂载）。文件名和环境变量要匹配：

```bash
kubectl -n argocd create secret generic sops-age-key \
  --from-file=keys.txt=/secure/path/keys.txt
```

repo-server 需要设置：

```yaml
env:
  - name: SOPS_AGE_KEY_FILE
    value: /home/argocd/.config/sops/age/keys.txt
volumeMounts:
  - name: sops-age-key
    mountPath: /home/argocd/.config/sops/age
    readOnly: true
volumes:
  - name: sops-age-key
    secret:
      secretName: sops-age-key
```

还需按 Argo CD 和 KSOPS 当前版本安装 `ksops` 二进制，并为 Kustomize 启用 exec 插件：

```yaml
configs:
  cm:
    kustomize.buildOptions: "--enable-alpha-plugins --enable-exec"
```

生产环境请将 KSOPS 镜像按版本或摘要固定；升级前在非生产集群验证。Argo CD 的 Config Management Plugin 使用 sidecar 机制，若选择 Helm + SOPS 或自定义渲染流程，应遵循该机制部署插件，避免把自定义脚本直接塞进 repo-server 主容器。

## 上线前的安全检查清单

- [ ] Git 仓库已启用 secret scanning / pre-commit 检查；历史明文泄漏已轮换，而非只删除文件。
- [ ] `.sops.yaml` 使用团队公钥或云 KMS；生产密钥不写入 CI 变量、镜像或 Git。
- [ ] Argo CD 的解密私钥仅 repo-server 可读；应用 Pod 不应自动获得它。
- [ ] `argocd-repo-server` 日志、调试输出和失败通知不会打印渲染后的 Secret。
- [ ] 为私钥准备双人可访问的恢复路径，并定期演练轮换与灾难恢复。
- [ ] 对生产同步配置项目、命名空间和 RBAC 边界，避免任意仓库借 repo-server 身份解密。

## 密钥轮换：不要等事故发生

Age 支持为同一 SOPS 文件配置多个 recipient，因此轮换可以平滑进行：先把新公钥加入规则并对已有密文执行 `sops updatekeys`，再把新私钥部署到 Argo CD 和授权成员，验证同步正常后移除旧公钥与旧私钥。整个过程应由变更单或 PR 记录，且先在测试环境演练。

如果泄漏的是**业务密钥**，加密文件本身并不能挽回风险：应先在密钥提供方轮换 Token/密码，再更新并加密新值。若明文已进入 Git 历史，还需评估历史清理；无论是否清理成功，都假定它已被读取并完成轮换。

## 原理：SOPS、Age 与 GitOps 各自做什么

- **Age** 是加密密钥工具：用 recipient 公钥加密，持有对应私钥的人才能解密。
- **SOPS** 是结构化配置加密工具：它保留 YAML/JSON/ENV 的非敏感结构，对选定字段加密，并写入解密所需的元数据。
- **KSOPS** 将 SOPS 接入 Kustomize：在渲染 Kubernetes 清单时解密指定文件。
- **Argo CD** 仍只负责从 Git 计算期望状态并同步；它不应成为通用的密钥浏览器。

因此，安全的关键不是“加密算法多复杂”，而是**谁能解密、在哪里解密、解密结果是否会被日志或制品带走**。把这些边界设计清楚，GitOps 才能既快速又可信。

## 进一步阅读

- [SOPS 官方文档](https://getsops.io/docs/)
- [SOPS 配置规则参考](https://getsops.io/docs/reference/)
- [KSOPS：Kustomize 的 SOPS 集成](https://github.com/viaduct-ai/kustomize-sops)
- [Argo CD Config Management Plugins](https://argo-cd.readthedocs.io/en/stable/operator-manual/config-management-plugins/)

从一份非关键业务的 `Secret` 开始试点：验证 PR、同步、回滚、轮换四个动作都顺畅，再把模式推广到更多应用。这样做，GitOps 的可见性不会被安全牺牲，安全也不会沦为发布之后才补的工作。
