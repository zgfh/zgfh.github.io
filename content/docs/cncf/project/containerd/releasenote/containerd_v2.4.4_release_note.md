来源: https://github.com/containerd/containerd/releases/tag/v2.4.4

# containerd/containerd v2.4.4 Release Notes

Published at: 2026-12-22T21:31:15Z

Welcome to the v2.4.4 release of containerd!

The fourth patch release for containerd 2.4 contains various fixes and updates including security patches.

### Security Updates

* **containerd**
  * [**CVE-2026-53490**](https://github.com/containerd/containerd/security/advisories/GHSA-f8w3-6xjc-xvf6)
  * [**CVE-2026-156993**](https://github.com/containerd/containerd/security/advisories/GHSA-mg9q-2m7w-vv47)
  * [**CVE-2026-156994**](https://github.com/containerd/containerd/security/advisories/GHSA-pg7v-24wh-2qrv)

### Highlights

#### Container Runtime Interface (CRI)

* Fix data race across concurrent image pulls and reuse HTTP connections when using deprecated registry.mirrors configuration ([#14808](https://github.com/containerd/containerd/pull/14808))
* Fix bug where configured pod_annotations and sandbox annotations were not passed to the sandbox controller ([#14784](https://github.com/containerd/containerd/pull/14784))

#### Image Distribution

* Add sync_fs unpack option to the transfer plugin ([#14788](https://github.com/containerd/containerd/pull/14788))

#### Runtime

* Fix bug where default conf.d imports were not loaded and config dump/migrate ignored missing imports ([#14731](https://github.com/containerd/containerd/pull/14731))
* Fix bug where shim cleanup leaked shim processes and containers ([#14697](https://github.com/containerd/containerd/pull/14697))

Please try out the release binaries and report any issues at https://github.com/containerd/containerd/issues.

### Contributors

* Samuel Karp
* Akihiro Suda
* Maksym Pavlenko
* Chris Henzie
* Derek McGowan
* Jacob Gabrielson
* Phil Estes
* Sebastiaan van Stijn
* ningmingxiao
* suntp

### Changes
<details><summary>39 commits</summary>
<p>

* Prepare release notes for v2.4.4 ([#14846](https://github.com/containerd/containerd/pull/14846))
  * [`b2b9a3603a`](https://github.com/containerd/containerd/commit/b2b9a3603aac731958405b24076839278845d6da) Prepare release notes for v2.4.4
  * [`9212ec8a93`](https://github.com/containerd/containerd/commit/9212ec8a939aaf44c45e3d1c225ce693e56642f9) bump github.com/containerd/callscreen@v0.1.0
  * [`3c9fde0078`](https://github.com/containerd/containerd/commit/3c9fde0078f4250c91f9850aa8efdd5843c95d35) remotes/docker/config: use strconv.FormatBool
  * [`801588ba33`](https://github.com/containerd/containerd/commit/801588ba33294d26b5cf97d7fafb85050e0701dd) Merge commit from fork
  * [`4562759d1a`](https://github.com/containerd/containerd/commit/4562759d1a93e19fb816df964864a10f64ef86f2) client: restrict checkpoint runtime selection
  * [`78bac845c4`](https://github.com/containerd/containerd/commit/78bac845c4da97869f6bef5fbb0ba5c18a6ee637) Merge commit from fork
  * [`9176df5afb`](https://github.com/containerd/containerd/commit/9176df5afb1d9ead9e67cfbb6728f65113be685f) core/unpack: bound layer fetch concurrency
  * [`e1a49f79c5`](https://github.com/containerd/containerd/commit/e1a49f79c54b23fcc6b6ae02c93593d7ad1b7ce2) core/unpack: bound queued layer references
  * [`4ef71780ff`](https://github.com/containerd/containerd/commit/4ef71780ffbb8e75abf76a1dd7460a29d2c2fbeb) core/images: move traversal limits to an internal package
  * [`66dbd51116`](https://github.com/containerd/containerd/commit/66dbd51116457a025f686ce6c12c0461769dfd9c) Merge commit from fork
  * [`0f4d88548f`](https://github.com/containerd/containerd/commit/0f4d88548f0ca719db0f0b6070a7facf82e5adc8) docs/security: define destination policy scope
  * [`bd8c2a249e`](https://github.com/containerd/containerd/commit/bd8c2a249ec1ee5815eaae520980ec6fae39b43a) containerd-stress: screen image pulls
  * [`e01981525f`](https://github.com/containerd/containerd/commit/e01981525f42b0781f99ad1d6f8bbe866c3b3301) ctr: screen registry requests by default
  * [`96f1b49e49`](https://github.com/containerd/containerd/commit/96f1b49e49766393d6083a6a062c9f79fd1c73e8) cri: add enforce_local_pull_destination_policy
  * [`2c531907b3`](https://github.com/containerd/containerd/commit/2c531907b31ecb9d09863cfaf8892479076c7cb9) transfer: add enforce_destination_policy config
  * [`00cc586c60`](https://github.com/containerd/containerd/commit/00cc586c60d7cd23e4bbd223e7ee5dfe418ec615) remotes/docker: add destination policy support
* update runc binary to v1.6.1 to fix CVE-2026-133553 ([#14817](https://github.com/containerd/containerd/pull/14817))
  * [`00df888fad`](https://github.com/containerd/containerd/commit/00df888fad32f8cc100df2125fd544eaa4d49e7d) update runc binary to v1.6.1
* CI: update Fedora to 45 ([#14816](https://github.com/containerd/containerd/pull/14816))
  * [`286a60881c`](https://github.com/containerd/containerd/commit/286a60881cb9976b11a46c00fff24ea7bd510d21) CI: update Fedora to 45
* cri: copy slice in registryEndpoints and cache transports in registryHosts ([#14808](https://github.com/containerd/containerd/pull/14808))
  * [`d9187a2840`](https://github.com/containerd/containerd/commit/d9187a2840d95c1a314ba09050671a1ac938bf60) cri: cache transports in registryHosts
  * [`8222253a07`](https://github.com/containerd/containerd/commit/8222253a075ddd998edceb1fee703c4f1312496c) cri: copy slice in registryEndpoints
* cri: pass pod annotations to the sandbox controller ([#14784](https://github.com/containerd/containerd/pull/14784))
  * [`a2fea11d32`](https://github.com/containerd/containerd/commit/a2fea11d329b5bd27f6fe9d7aaf535720fb2b8b4) docs: describe the annotations passed to the sandbox controller
  * [`1378f9d065`](https://github.com/containerd/containerd/commit/1378f9d0654379e02166fdb770ca4304a9d81472) cri: pass pod annotations to the sandbox controller
* transfer: add sync_fs option for unpack ([#14788](https://github.com/containerd/containerd/pull/14788))
  * [`a2fe995cc4`](https://github.com/containerd/containerd/commit/a2fe995cc47f2913b1e063ba3f0cc3828b8a3d46) transfer: add sync_fs option for unpack
* Load default conf.d imports and report missing files ([#14731](https://github.com/containerd/containerd/pull/14731))
  * [`2d92022661`](https://github.com/containerd/containerd/commit/2d92022661aed81fa27de68f25c95ade930684a6) Load default config imports
  * [`3fde1a73ca`](https://github.com/containerd/containerd/commit/3fde1a73cab166071f56a5ef0ae74021c5dff936) cmd/containerd: report missing config imports in dump and migrate
* Update to go1.27.5 and go1.26.12 ([#14735](https://github.com/containerd/containerd/pull/14735))
  * [`044c3fdd24`](https://github.com/containerd/containerd/commit/044c3fdd243b89728f9d5cf677d5560c7aa015e8) Update to go1.27.5 and go1.26.12
* core/runtime/v2: wait for the shim's delete action in cleanupShimTask ([#14697](https://github.com/containerd/containerd/pull/14697))
  * [`4f6a69a91c`](https://github.com/containerd/containerd/commit/4f6a69a91ca93bfb420f3bde6842721c8d4d4943) core/runtime/v2: wait for the shim's delete action in cleanupShimTask
  * [`18451c2da1`](https://github.com/containerd/containerd/commit/18451c2da1941ed6d77b767c468ce24b5f3201c8) core/runtime/v2: close and wait on shim clients through interfaces
* update runc binary to v1.6.0 ([#14694](https://github.com/containerd/containerd/pull/14694))
  * [`7332dbb5e2`](https://github.com/containerd/containerd/commit/7332dbb5e23c2eaa3a298560b6db9151d85ad6a2) update runc binary to v1.6.0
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

Previous release can be found at [v2.4.3](https://github.com/containerd/containerd/releases/tag/v2.4.3)
### Which file should I download?
* `containerd-<VERSION>-<OS>-<ARCH>.tar.gz`:         ✅Recommended. Dynamically linked with glibc 2.35 (Ubuntu 22.04).
* `containerd-static-<VERSION>-<OS>-<ARCH>.tar.gz`:  Statically linked. Expected to be used on Linux distributions that do not use glibc >= 2.35. Not position-independent.

In addition to containerd, typically you will have to install [runc](https://github.com/opencontainers/runc/releases) and [CNI plugins](https://github.com/containernetworking/plugins/releases) from their official sites too.

See also the [Getting Started](https://github.com/containerd/containerd/blob/main/docs/getting-started.md) documentation.
