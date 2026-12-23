来源: https://github.com/containerd/containerd/releases/tag/v2.3.9

# containerd/containerd v2.3.9 Release Notes

Published at: 2026-12-22T21:32:23Z

Welcome to the v2.3.9 release of containerd!

The ninth patch release for containerd 2.3 contains various fixes and updates including security patches.

### Security Updates

* **containerd**
  * [**CVE-2026-53490**](https://github.com/containerd/containerd/security/advisories/GHSA-f8w3-6xjc-xvf6)
  * [**CVE-2026-156993**](https://github.com/containerd/containerd/security/advisories/GHSA-mg9q-2m7w-vv47)
  * [**CVE-2026-156994**](https://github.com/containerd/containerd/security/advisories/GHSA-pg7v-24wh-2qrv)

### Highlights

#### Container Runtime Interface (CRI)

* Fix data race across concurrent image pulls and reuse HTTP connections when using deprecated registry.mirrors configuration ([#14818](https://github.com/containerd/containerd/pull/14818))
* Fix bug where configured pod_annotations and sandbox annotations were not passed to the sandbox controller ([#14785](https://github.com/containerd/containerd/pull/14785))

#### Image Distribution

* Add sync_fs unpack option to the transfer plugin ([#14787](https://github.com/containerd/containerd/pull/14787))

#### Runtime

* Fix bug where default conf.d imports were not loaded and config dump/migrate ignored missing imports ([#14730](https://github.com/containerd/containerd/pull/14730))
* Fix bug where shim state was not cleaned up and task exit and delete events were not published when a sandbox API shim disconnected ([#14741](https://github.com/containerd/containerd/pull/14741))
* Fix bug where shim cleanup leaked shim processes and containers ([#14698](https://github.com/containerd/containerd/pull/14698))

Please try out the release binaries and report any issues at https://github.com/containerd/containerd/issues.

### Contributors

* Samuel Karp
* Maksym Pavlenko
* Akihiro Suda
* Chris Henzie
* Phil Estes
* Derek McGowan
* Davanum Srinivas
* Jacob Gabrielson
* Sebastiaan van Stijn
* Wei Fu
* ningmingxiao
* suntp

### Changes
<details><summary>40 commits</summary>
<p>

* Prepare release notes for v2.3.9 ([#14847](https://github.com/containerd/containerd/pull/14847))
  * [`c5419d2295`](https://github.com/containerd/containerd/commit/c5419d2295460815cb2d372b3b990c8bed0fdbc9) Prepare release notes for v2.3.9
  * [`92416b07bb`](https://github.com/containerd/containerd/commit/92416b07bbe1ed18017e9a631f3541623ea13965) bump github.com/containerd/callscreen@v0.1.0
  * [`83d071fa30`](https://github.com/containerd/containerd/commit/83d071fa3015fe459c78d25d884ca622f982ae4c) remotes/docker/config: use strconv.FormatBool
  * [`5b55fb336c`](https://github.com/containerd/containerd/commit/5b55fb336cb87d77fae34bb6307f3c11a3e17b76) Merge commit from fork
  * [`754c5a71a2`](https://github.com/containerd/containerd/commit/754c5a71a2c4f43af6af1eab59a0c2fe06ad1d02) client: restrict checkpoint runtime selection
  * [`f8f74d5b90`](https://github.com/containerd/containerd/commit/f8f74d5b9003fa493db1c6f8a11b47217bcac1fa) Merge commit from fork
  * [`e2ee7e7a59`](https://github.com/containerd/containerd/commit/e2ee7e7a59516e2bb5679d1be0dfffcb81ae356e) core/unpack: bound layer fetch concurrency
  * [`8c2141faaa`](https://github.com/containerd/containerd/commit/8c2141faaa56d997808314c47d024cdf34775a4f) core/unpack: bound queued layer references
  * [`35855f23ad`](https://github.com/containerd/containerd/commit/35855f23ad4324c049e121807cc4aedb6ddeedfc) core/images: move traversal limits to an internal package
  * [`6bcbfe2136`](https://github.com/containerd/containerd/commit/6bcbfe2136d40b7d25329695036345335892c0ed) Merge commit from fork
  * [`66ae59175f`](https://github.com/containerd/containerd/commit/66ae59175f44d554382c115b367432e04af5d2a3) containerd-stress: screen image pulls
  * [`5bf9878989`](https://github.com/containerd/containerd/commit/5bf98789898f5ac75f594e2a0cf3566e27f00810) ctr: screen registry requests by default
  * [`6b3af83522`](https://github.com/containerd/containerd/commit/6b3af8352262a3a424b1a84ad42ff411450eb52b) cri: add enforce_local_pull_destination_policy
  * [`fc74fe63af`](https://github.com/containerd/containerd/commit/fc74fe63afd7f0523c6861e5c2407501bdc5671f) transfer: add enforce_destination_policy config
  * [`1ba5ed5bed`](https://github.com/containerd/containerd/commit/1ba5ed5bed785a79a9e53c03c0c10d611c695c9a) remotes/docker: add destination policy support
* cri: copy slice in registryEndpoints and cache transports in registryHosts ([#14818](https://github.com/containerd/containerd/pull/14818))
  * [`d50a4ba290`](https://github.com/containerd/containerd/commit/d50a4ba2905e71c972ae2b7c1c7c4c61cb7a39ff) cri: cache transports in registryHosts
  * [`6f1a651a45`](https://github.com/containerd/containerd/commit/6f1a651a4523b3b02ac7a0f9ebfe77b8b3ff504b) cri: copy slice in registryEndpoints
* CI: update Fedora to 45 ([#14815](https://github.com/containerd/containerd/pull/14815))
  * [`ba00c31ba8`](https://github.com/containerd/containerd/commit/ba00c31ba82f00a4a91c09fe28eb51b97ca38ad5) CI: update Fedora to 45
* integration: deflake TestFailFastWhenConnectShim ([#14805](https://github.com/containerd/containerd/pull/14805))
  * [`6215651cd4`](https://github.com/containerd/containerd/commit/6215651cd4a013ab9f05861d26e2ca348ba1f2f7) integration: deflake TestFailFastWhenConnectShim
* script/setup/install-runc: build runc statically ([#14466](https://github.com/containerd/containerd/pull/14466))
  * [`83ef0db49c`](https://github.com/containerd/containerd/commit/83ef0db49c2b09e3060f47bcaccca7eb7f1e12a4) script/setup/install-runc: build runc statically
* cri: pass pod annotations to the sandbox controller ([#14785](https://github.com/containerd/containerd/pull/14785))
  * [`0cfbf60f3a`](https://github.com/containerd/containerd/commit/0cfbf60f3abb691934aa3f657e124b57a5e7249d) docs: describe the annotations passed to the sandbox controller
  * [`765addcd7e`](https://github.com/containerd/containerd/commit/765addcd7e4445daf1a67599c9e09f0e9387d0d1) cri: pass pod annotations to the sandbox controller
* transfer: add sync_fs option for unpack ([#14787](https://github.com/containerd/containerd/pull/14787))
  * [`5082b6df91`](https://github.com/containerd/containerd/commit/5082b6df91a77187c2982c01e6b1ca133880050b) transfer: add sync_fs option for unpack
* Load default conf.d imports and report missing files ([#14730](https://github.com/containerd/containerd/pull/14730))
  * [`c4249d2c8e`](https://github.com/containerd/containerd/commit/c4249d2c8e10a74647d3a1c1b5fadb26ceb9d10f) Load default config imports
  * [`b97f7e3dc9`](https://github.com/containerd/containerd/commit/b97f7e3dc998c3565b4ef61ee04220b89bb35b09) cmd/containerd: report missing config imports in dump and migrate
* cherry-pick: runtime: invoke shim.Delete when connection is closed ([#14741](https://github.com/containerd/containerd/pull/14741))
  * [`c7ff417dcb`](https://github.com/containerd/containerd/commit/c7ff417dcbdf35e0d639e753c7f11bb7afc92649) runtime: invoke shim.Delete when connection is closed
* Update to go1.26.12 ([#14736](https://github.com/containerd/containerd/pull/14736))
  * [`db1b7f7a9a`](https://github.com/containerd/containerd/commit/db1b7f7a9a1cc72530e318434f8ee36c63ad49ee) Update to go1.26.12
* core/runtime/v2: wait for the shim's delete action in cleanupShimTask ([#14698](https://github.com/containerd/containerd/pull/14698))
  * [`cc052a9f69`](https://github.com/containerd/containerd/commit/cc052a9f694c92d290818b32d891c4db7d2958ec) core/runtime/v2: wait for the shim's delete action in cleanupShimTask
  * [`aeeeafb176`](https://github.com/containerd/containerd/commit/aeeeafb176273b21dc2f842c18e42778d74bd930) core/runtime/v2: close and wait on shim clients through interfaces
</p>
</details>

### Changes from containerd/callscreen
<details><summary>27 commits</summary>
<p>

* export RedactURL and strip URL fragments ([containerd/callscreen#7](https://github.com/containerd/callscreen/pull/7))
  * [`94907b5`](https://github.com/containerd/callscreen/commit/94907b58b42478a66ad2c36c909bee306dcf58c4) export RedactURL and strip URL fragments
* fix proxied request body close test flake ([containerd/callscreen#6](https://github.com/containerd/callscreen/pull/6))
  * [`03b3493`](https://github.com/containerd/callscreen/commit/03b3493db7575781ebaf7fa732a891a09f673f07) fix proxied request body close test flake
* Address Astra findings ([containerd/callscreen#5](https://github.com/containerd/callscreen/pull/5))
  * [`5d16b7b`](https://github.com/containerd/callscreen/commit/5d16b7b94154d9f695f58765c000d7f554e7c59c) validate Wrap policies and WithTarget errors
  * [`131aaf3`](https://github.com/containerd/callscreen/commit/131aaf33c605f6d1dbd6dd8e1475582da897ff62) harden target dial, matching, and peer checks
  * [`0fbee87`](https://github.com/containerd/callscreen/commit/0fbee8738b2bd2e6e423bcd3dbf0134e5cc51273) classify additional cloud metadata addresses
* allow constructing a policy without WithTarget ([containerd/callscreen#4](https://github.com/containerd/callscreen/pull/4))
  * [`e7c339c`](https://github.com/containerd/callscreen/commit/e7c339c50411ce9b894eedecea653021b891718e) allow constructing a policy without WithTarget
* Carbon cyber findings ([containerd/callscreen#3](https://github.com/containerd/callscreen/pull/3))
  * [`f4f2c12`](https://github.com/containerd/callscreen/commit/f4f2c12dce630c172753e15120f5b1be749d99d4) fix canceled-dial idle conn test flake
  * [`129f330`](https://github.com/containerd/callscreen/commit/129f330f81bb533dc4d5f01c776dc272399c6a8d) classify additional metadata endpoints
  * [`e0c85a8`](https://github.com/containerd/callscreen/commit/e0c85a8a83b5a69fb369cdcbdcc087db82b1cd9a) reject empty hosts in RoundTrip and DialContext
  * [`c3da936`](https://github.com/containerd/callscreen/commit/c3da936a526a3277764eed06cf995f620fb04db4) close request body on early RoundTrip errors
  * [`a1358d5`](https://github.com/containerd/callscreen/commit/a1358d5ce154c6f72a34fd5f82ad8cb123b2f8a5) parse zoned IPv4 and fail closed in veto
* Address Argon cyber findings ([containerd/callscreen#1](https://github.com/containerd/callscreen/pull/1))
  * [`c6ca04e`](https://github.com/containerd/callscreen/commit/c6ca04e613b982b163dc8ef665925bf5ba923485) record the target's class on first response
  * [`e5260a6`](https://github.com/containerd/callscreen/commit/e5260a6cf5e7e728b159ef848fac1365f7cca76a) document class scope, Wrap, and url.Error limits
  * [`b1a1e7d`](https://github.com/containerd/callscreen/commit/b1a1e7dbb3a0eecdd27276add1413f580f97f8f9) classify fec0::/10, ::/96, and ::ffff:0:0:0/96
  * [`f5c46ae`](https://github.com/containerd/callscreen/commit/f5c46aea16f94d61e16e7c635fc303e5fb80d9a4) add a README, the license, and CI
  * [`e237c79`](https://github.com/containerd/callscreen/commit/e237c79224e0e643bc25789954240b96f16dfbda) add report-only mode and the denial callback
  * [`e8f8184`](https://github.com/containerd/callscreen/commit/e8f818417425c9f9e477755ef72c75f97c877ad8) add the RoundTripper and installation
  * [`ab9b17c`](https://github.com/containerd/callscreen/commit/ab9b17ced2b1b3566e73941c3a460f7f376d9a49) record the target's class from its first attempt
  * [`d497cb4`](https://github.com/containerd/callscreen/commit/d497cb4796b7c8cb8bf21aa56202d1b9aa4ee78c) add direct-mode dialing and the DNS test harness
  * [`7f1d838`](https://github.com/containerd/callscreen/commit/7f1d8385659ceb0ee2a5d06922d3bdf3dae46fa4) add the policy, its options, and the decision
  * [`96a8235`](https://github.com/containerd/callscreen/commit/96a8235477e845d7f17e2a8bdb6acb1b79babe02) add module and address classification
</p>
</details>

### Dependency Changes

* **github.com/containerd/callscreen**  v0.1.0 **_new_**

Previous release can be found at [v2.3.8](https://github.com/containerd/containerd/releases/tag/v2.3.8)
* `containerd-<VERSION>-<OS>-<ARCH>.tar.gz`:         ✅Recommended. Dynamically linked with glibc 2.35 (Ubuntu 22.04).
* `containerd-static-<VERSION>-<OS>-<ARCH>.tar.gz`:  Statically linked. Expected to be used on Linux distributions that do not use glibc >= 2.35. Not position-independent.

In addition to containerd, typically you will have to install [runc](https://github.com/opencontainers/runc/releases) and [CNI plugins](https://github.com/containernetworking/plugins/releases) from their official sites too.

See also the [Getting Started](https://github.com/containerd/containerd/blob/main/docs/getting-started.md) documentation.
