来源: https://github.com/containerd/containerd/releases/tag/v2.0.15

# containerd/containerd v2.0.15 Release Notes

Published at: 2026-12-22T21:39:18Z

Welcome to the v2.0.15 release of containerd!

The fifteenth patch release for containerd 2.0 contains various fixes and updates including security patches.

### Security Updates

* **containerd**
  * [**CVE-2026-53490**](https://github.com/containerd/containerd/security/advisories/GHSA-f8w3-6xjc-xvf6)
  * [**CVE-2026-156993**](https://github.com/containerd/containerd/security/advisories/GHSA-mg9q-2m7w-vv47)
  * [**CVE-2026-156994**](https://github.com/containerd/containerd/security/advisories/GHSA-pg7v-24wh-2qrv)

### Highlights

#### Container Runtime Interface (CRI)

* Fix data race across concurrent image pulls and reuse HTTP connections when using deprecated registry.mirrors configuration ([#14819](https://github.com/containerd/containerd/pull/14819))
* Fix bug where configured pod_annotations and sandbox annotations were not passed to the sandbox controller ([#14786](https://github.com/containerd/containerd/pull/14786))
* Fix runtime_platforms migration from config v2 to v3 ([#14425](https://github.com/containerd/containerd/pull/14425))

#### Image Distribution

* Fix HTTP registry hosts with dial_timeout attempting HTTPS first ([#14842](https://github.com/containerd/containerd/pull/14842))
* Fix image pulls attempting registry hosts configured without pull capability ([#14664](https://github.com/containerd/containerd/pull/14664))
* Fix image push hanging indefinitely when registry authorization fails ([#14515](https://github.com/containerd/containerd/pull/14515))

#### Image Storage

* Fix errors reading unset runtime options or sandbox spec ([#14402](https://github.com/containerd/containerd/pull/14402))

#### Runtime

* Fix bug where shim state was not cleaned up and task exit and delete events were not published when a sandbox API shim disconnected ([#14742](https://github.com/containerd/containerd/pull/14742))
* Apply hardening to deny AF_ALG and AF_VSOCK sockets in the default AppArmor profile ([#14681](https://github.com/containerd/containerd/pull/14681))
* Fix default AppArmor profile denying signals and ptrace between processes of the same container when profiles are stacked ([#14589](https://github.com/containerd/containerd/pull/14589))

#### Snapshotters

* Fix overlay directory removal and rename failures in rootless mode with tmpfs root on Linux 6.6+ ([#14611](https://github.com/containerd/containerd/pull/14611))
* Avoid overriding user-configured index mount option in overlayfs snapshotter ([#14490](https://github.com/containerd/containerd/pull/14490))

Please try out the release binaries and report any issues at https://github.com/containerd/containerd/issues.

### Contributors

* Samuel Karp
* Maksym Pavlenko
* Akihiro Suda
* Chris Henzie
* Phil Estes
* Sebastiaan van Stijn
* Jin Dong
* Mike Brown
* Paweł Gronowski
* Sebastien Tardif
* Sergey Kanzhelev
* Wei Fu
* AprilNEA
* Harsh Rawat
* Ivan Hell
* Kazuyoshi Kato
* Tõnis Tiigi
* jony montana
* ningmingxiao

### Changes
<details><summary>76 commits</summary>
<p>

* Prepare release notes for v2.0.15 ([#14849](https://github.com/containerd/containerd/pull/14849))
  * [`ac3d9297a4`](https://github.com/containerd/containerd/commit/ac3d9297a4a3279ad99d64ccb1f1c54ffd2e7426) Prepare release notes for v2.0.15
  * [`898fa535c0`](https://github.com/containerd/containerd/commit/898fa535c0d242b91db4d5524caa1509cf1ecfa4) bump github.com/containerd/callscreen@v0.1.0
  * [`0903ba05f2`](https://github.com/containerd/containerd/commit/0903ba05f2f86254e729e933e4b3cadb3b954e5b) remotes/docker/config: use strconv.FormatBool
  * [`b93db26ee4`](https://github.com/containerd/containerd/commit/b93db26ee4eeab694017f0229f4bfe1798d75caa) Merge commit from fork
  * [`663f02ff2f`](https://github.com/containerd/containerd/commit/663f02ff2f29ac35218dc33c3fcc46df66cd3b52) client: restrict checkpoint runtime selection
  * [`7e57911c11`](https://github.com/containerd/containerd/commit/7e57911c11238d91337bbcb48daa557c90b55477) Merge commit from fork
  * [`228f3ab28a`](https://github.com/containerd/containerd/commit/228f3ab28a2b671bba048fe2204fb9e78fa56a5d) core/unpack: bound layer fetch concurrency
  * [`ddd7d5bc4f`](https://github.com/containerd/containerd/commit/ddd7d5bc4f50b65144dbaae9b8cff05ed9611cb3) core/unpack: bound queued layer references
  * [`70046e05ff`](https://github.com/containerd/containerd/commit/70046e05ff64abea6b47daa3c419fe04d0e0b196) core/images: move traversal limits to an internal package
  * [`66c8bf8da1`](https://github.com/containerd/containerd/commit/66c8bf8da1193d8345e2aabe4c6e2344a3a61157) Merge commit from fork
  * [`bc646768d4`](https://github.com/containerd/containerd/commit/bc646768d40d434ff7fece47d4354087b69a5dc3) containerd-stress: screen image pulls
  * [`c863769180`](https://github.com/containerd/containerd/commit/c863769180cd4977161d89495cb6013ac063b9de) ctr: screen registry requests by default
  * [`85624fa4c7`](https://github.com/containerd/containerd/commit/85624fa4c7a43a2708820b3cc870e14d0eb2aa8e) cri: add enforce_local_pull_destination_policy
  * [`3536619368`](https://github.com/containerd/containerd/commit/35366193681147b94c8e5fbf973109e98eda15fe) transfer: add enforce_destination_policy config
  * [`bdeb292609`](https://github.com/containerd/containerd/commit/bdeb29260954929861f486538cc3e94b8f386794) remotes/docker: add destination policy support
* [hosts] wrong explicitTLS value when dialTimeout is set ([#14842](https://github.com/containerd/containerd/pull/14842))
  * [`7ef429a509`](https://github.com/containerd/containerd/commit/7ef429a509b8e6c21fe119a981cc21361f3bc36a) move host tlsconfig update to a separate function
  * [`fae1bf98ab`](https://github.com/containerd/containerd/commit/fae1bf98ab89e13298b701f25886f31c2f45110b) wrong explicitTLS value when dialTimeout is set
* cri: copy slice in registryEndpoints and cache transports in registryHosts ([#14819](https://github.com/containerd/containerd/pull/14819))
  * [`3afd2bd3c9`](https://github.com/containerd/containerd/commit/3afd2bd3c9a4ff2b9d78cd0d118dfb75d0aefa8e) cri: cache transports in registryHosts
  * [`c95b11b1ac`](https://github.com/containerd/containerd/commit/c95b11b1ac36feddfe795b2ea1565721c2a6c406) cri: copy slice in registryEndpoints
* CI: update Fedora to 45 ([#14814](https://github.com/containerd/containerd/pull/14814))
  * [`2de8a4c823`](https://github.com/containerd/containerd/commit/2de8a4c8233319f5b9c53498e36a5ec8b1482645) CI: update Fedora to 45
* integration: deflake TestFailFastWhenConnectShim ([#14802](https://github.com/containerd/containerd/pull/14802))
  * [`d0d0de42df`](https://github.com/containerd/containerd/commit/d0d0de42df099a213ba7c8d0982b112882b9e87b) integration: deflake TestFailFastWhenConnectShim
* cri: pass pod annotations to the sandbox controller ([#14786](https://github.com/containerd/containerd/pull/14786))
  * [`ad68c0c8dc`](https://github.com/containerd/containerd/commit/ad68c0c8dc446245ff4526ef63c6de18df6f5b15) docs: describe the annotations passed to the sandbox controller
  * [`2633303d90`](https://github.com/containerd/containerd/commit/2633303d90745dbcd58b07782e7e2917eddf4b4b) cri: pass pod annotations to the sandbox controller
* Set annotations parameter in CreateSandbox request ([#14782](https://github.com/containerd/containerd/pull/14782))
  * [`0710645283`](https://github.com/containerd/containerd/commit/0710645283269a2afc81560b29b9ceaf01c27ae3) set annotations parameter in CreateSandbox request
* go.mod: Go v1.26, otel v1.47.0, klauspost/compress v1.20.2, moby/sys/user v0.5.1, x/net v0.60.0, etc.; update Go to 1.26.11 ([#14646](https://github.com/containerd/containerd/pull/14646))
  * [`a0cc25d690`](https://github.com/containerd/containerd/commit/a0cc25d6900444f847e7ae1b281538c88240b24f) vendor: github.com/go-jose/go-jose/v4 v4.1.7 (security)
  * [`904c83820e`](https://github.com/containerd/containerd/commit/904c83820e26373cac74c168f15608fff5c88905) vendor: github.com/go-jose/go-jose/v4 v4.1.6 (security)
  * [`d976fa7e8d`](https://github.com/containerd/containerd/commit/d976fa7e8d5605417704731b2f6264dc845a229c) vendor: github.com/go-jose/go-jose/v4 v4.1.5
  * [`eb3943cc6b`](https://github.com/containerd/containerd/commit/eb3943cc6bfe2e69a6727fd964dcfb0f58e4f248) go.mod: github.com/moby/sys/user v0.5.1
  * [`431e454741`](https://github.com/containerd/containerd/commit/431e454741083f6f037930703b0cf5f1fa7945b1) update to go1.26.11
  * [`eb7ad9db48`](https://github.com/containerd/containerd/commit/eb7ad9db4875c7aeae2ccd8dbf388194f01e678f) go.mod: github.com/gorilla/websocket v1.5.1
  * [`fb838e8130`](https://github.com/containerd/containerd/commit/fb838e8130452de25250951aa78f7d794838fa18) go.mod: golang.org/x/net v0.60.0
  * [`6760451645`](https://github.com/containerd/containerd/commit/6760451645498c7b87bf0cf3a964e0bf0e1b9f94) go.mod: github.com/moby/sys/user v0.4.1
  * [`2a78bb1664`](https://github.com/containerd/containerd/commit/2a78bb166489aa15d694be3858915a0b69979486) pkg/oci: update TestOpenUserFileCapsReads to use newlined data
  * [`a7ceef63ed`](https://github.com/containerd/containerd/commit/a7ceef63ed6ac96fc91bac048da2eaf0ce3d8986) go.mod: github.com/klauspost/compress v1.20.2
  * [`6815e72d58`](https://github.com/containerd/containerd/commit/6815e72d5884ec70ff39518889628c40c62d8cb8) go.mod: go.opentelemetry.io/otel v1.47.0
  * [`ed60e46a83`](https://github.com/containerd/containerd/commit/ed60e46a83910bbffc3ea7d3df7dbd3e968a2ac2) core/runtime/v2: remove uses of otelgrpc.UnaryClientInterceptor
  * [`6d236b212f`](https://github.com/containerd/containerd/commit/6d236b212f3b902aee067bd21324cc25ccc48591) Update to go1.26.9
  * [`f46458e2b7`](https://github.com/containerd/containerd/commit/f46458e2b777e2442d28852a015c0cfd1e228424) Bump Go to 1.26.0
  * [`c47406f06f`](https://github.com/containerd/containerd/commit/c47406f06fe08549e70d96ea47fb55e919354988) fix linter issues
* cherry-pick 2.0 runtime: invoke shim.Delete when connection is closed ([#14742](https://github.com/containerd/containerd/pull/14742))
  * [`a922597f72`](https://github.com/containerd/containerd/commit/a922597f728fee7be0bebcd8d16d5984e5f2e154) runtime: invoke shim.Delete when connection is closed
* docker: fetch only from hosts with pull capability (backport of f50f9… ([#14664](https://github.com/containerd/containerd/pull/14664))
  * [`5092f25399`](https://github.com/containerd/containerd/commit/5092f25399d8ce660079a534ec7a364d740afa52) docker: fetch only from hosts with pull capability
* contrib/apparmor: deny AF_ALG and AF_VSOCK sockets (backport of 29f1191f5, 5e1373098) ([#14681](https://github.com/containerd/containerd/pull/14681))
  * [`3e6d4fec7a`](https://github.com/containerd/containerd/commit/3e6d4fec7a151b416f1cf8c90c5827164e0d49aa) contrib/apparmor: Deny AF_VSOCK sockets in default container profile
  * [`efc93108ce`](https://github.com/containerd/containerd/commit/efc93108ce0ae97ec4c5610178f6d9e57a365259) contrib/apparmor: Deny AF_ALG sockets in default container profile
* overlay: use userxattr on tmpfs when it supports user xattrs ([#14611](https://github.com/containerd/containerd/pull/14611))
  * [`2bae783660`](https://github.com/containerd/containerd/commit/2bae78366012cd50577ff4def2ff2088c159d224) overlay: use userxattr on tmpfs when it supports user xattrs
* CI: install kernel-module-extra from image's point release ([#14617](https://github.com/containerd/containerd/pull/14617))
  * [`91b917ee3f`](https://github.com/containerd/containerd/commit/91b917ee3f27dc6a333b1bb6f85d2144161414f7) script/vm: install kernel-modules-extra from the image's point release
* apparmor: allow signals and ptrace for stacked profile peers ([#14589](https://github.com/containerd/containerd/pull/14589))
  * [`09604a85e6`](https://github.com/containerd/containerd/commit/09604a85e654cb6b62cd5b43c450fc44eadf1707) apparmor: allow signals and ptrace for unconfined stacked peers
* remotes/docker: close request body when authorization fails ([#14515](https://github.com/containerd/containerd/pull/14515))
  * [`05f5b038c9`](https://github.com/containerd/containerd/commit/05f5b038c93e166f5048605e2e3b1301dac3e702) remotes/docker: close request body when authorization fails
* overlay: don't override a configured index mount option ([#14490](https://github.com/containerd/containerd/pull/14490))
  * [`5ea335bfd6`](https://github.com/containerd/containerd/commit/5ea335bfd699482574c56b3d3a18eb0156098a6d) overlay: don't override a configured index mount option
* fixes for runtime_platforms migration ([#14425](https://github.com/containerd/containerd/pull/14425))
  * [`a8862db554`](https://github.com/containerd/containerd/commit/a8862db5547a186925f62ae6ef6e1a99dc0ebfd9) fixes for runtime_platforms migration
* fixes nil config flakes for spec and runtimeoptions ([#14402](https://github.com/containerd/containerd/pull/14402))
  * [`22c79d1830`](https://github.com/containerd/containerd/commit/22c79d1830960faff5df4ea4a5b2eda817fad7d8) fixes nil config flakes for spec and runtimeoptions
* workflows: pin runner to ubuntu-24.04 ([#14395](https://github.com/containerd/containerd/pull/14395))
  * [`d314e3253e`](https://github.com/containerd/containerd/commit/d314e3253e25571f542693bbe7146c4a549453d7) workflows: pin runner to ubuntu-24.04
* ci: retry limactl start on VM boot failure ([#14389](https://github.com/containerd/containerd/pull/14389))
  * [`4cffe8296c`](https://github.com/containerd/containerd/commit/4cffe8296c0cb1f1d6f8defb1571ae125fd2f51f) ci: retry limactl start on VM boot failure
* workflows: update release actions to Node 24 ([#14371](https://github.com/containerd/containerd/pull/14371))
  * [`ac1af6eb3c`](https://github.com/containerd/containerd/commit/ac1af6eb3cf2fc4cf808b021e7195c6e780be463) workflows: update release actions to Node 24
* script/vm: mask systemd-tmpfiles-clean.timer ([#14383](https://github.com/containerd/containerd/pull/14383))
  * [`03cf8c0f2b`](https://github.com/containerd/containerd/commit/03cf8c0f2b4bca8f2bf1f6f0461aaf7318e422ef) script/vm: mask systemd-tmpfiles-clean.timer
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

* **github.com/cenkalti/backoff/v5**                                               v5.0.3 **_new_**
* **github.com/containerd/callscreen**                                             v0.1.0 **_new_**
* **github.com/felixge/httpsnoop**                                                 v1.0.4 -> v1.1.0
* **github.com/go-jose/go-jose/v4**                                                v4.0.5 -> v4.1.7
* **github.com/go-logr/logr**                                                      v1.4.2 -> v1.4.4
* **github.com/google/go-cmp**                                                     v0.6.0 -> v0.7.0
* **github.com/gorilla/websocket**                                                 v1.5.0 -> v1.5.1
* **github.com/grpc-ecosystem/grpc-gateway/v2**                                    v2.22.0 -> v2.30.0
* **github.com/klauspost/compress**                                                v1.17.11 -> v1.20.2
* **github.com/moby/sys/user**                                                     v0.3.0 -> v0.5.1
* **github.com/stretchr/testify**                                                  v1.10.0 -> v1.12.1
* **go.opentelemetry.io/auto/sdk**                                                 v1.2.1 **_new_**
* **go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc**  v0.56.0 -> v0.70.0
* **go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp**                v0.56.0 -> v0.70.0
* **go.opentelemetry.io/otel**                                                     v1.31.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace**                            v1.31.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc**              v1.31.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp**              v1.31.0 -> v1.47.0
* **go.opentelemetry.io/otel/log**                                                 v1.47.0 **_new_**
* **go.opentelemetry.io/otel/metric**                                              v1.31.0 -> v1.47.0
* **go.opentelemetry.io/otel/sdk**                                                 v1.31.0 -> v1.47.0
* **go.opentelemetry.io/otel/trace**                                               v1.31.0 -> v1.47.0
* **go.opentelemetry.io/proto/otlp**                                               v1.3.1 -> v1.11.0
* **go.yaml.in/yaml/v3**                                                           v3.0.5 **_new_**
* **golang.org/x/crypto**                                                          v0.40.0 -> v0.57.0
* **golang.org/x/mod**                                                             v0.26.0 -> v0.41.0
* **golang.org/x/net**                                                             v0.42.0 -> v0.60.0
* **golang.org/x/oauth2**                                                          v0.30.0 -> v0.36.0
* **golang.org/x/sync**                                                            v0.16.0 -> v0.23.0
* **golang.org/x/sys**                                                             v0.34.0 -> v0.48.0
* **golang.org/x/term**                                                            v0.33.0 -> v0.46.0
* **golang.org/x/text**                                                            v0.27.0 -> v0.42.0
* **google.golang.org/genproto/googleapis/api**                                    5fefd90f89a9 -> 8a89bd6388cc
* **google.golang.org/genproto/googleapis/rpc**                                    324edc3d5d38 -> 8a89bd6388cc
* **google.golang.org/grpc**                                                       v1.68.1 -> v1.83.2
* **google.golang.org/protobuf**                                                   v1.35.2 -> v1.36.12

Previous release can be found at [v2.0.14](https://github.com/containerd/containerd/releases/tag/v2.0.14)
* `containerd-<VERSION>-<OS>-<ARCH>.tar.gz`:         ✅Recommended. Dynamically linked with glibc 2.31 (Ubuntu 20.04).
* `containerd-static-<VERSION>-<OS>-<ARCH>.tar.gz`:  Statically linked. Expected to be used on non-glibc Linux distributions. Not position-independent.

In addition to containerd, typically you will have to install [runc](https://github.com/opencontainers/runc/releases) and [CNI plugins](https://github.com/containernetworking/plugins/releases) from their official sites too.

See also the [Getting Started](https://github.com/containerd/containerd/blob/main/docs/getting-started.md) documentation.
