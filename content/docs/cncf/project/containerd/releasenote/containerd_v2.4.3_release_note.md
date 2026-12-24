来源: https://github.com/containerd/containerd/releases/tag/v2.4.3

# containerd/containerd v2.4.3 Release Notes

Published at: 2026-12-03T05:42:43Z

Welcome to the v2.4.3 release of containerd!

The third patch release for containerd 2.4 contains various fixes
and updates.

### Highlights

#### Container Runtime Interface (CRI)

* Fix image pulls being cancelled for no progress while layers are being unpacked ([#14618](https://github.com/containerd/containerd/pull/14618))

#### Image Distribution

* Fix image pulls attempting registry hosts configured without pull capability ([#14660](https://github.com/containerd/containerd/pull/14660))
* Fix image push hanging indefinitely when registry authorization fails ([#14448](https://github.com/containerd/containerd/pull/14448))

#### Image Storage

* Fix regression where content copy rejected "-1" as an unknown size ([#14435](https://github.com/containerd/containerd/pull/14435))

#### Runtime

* Apply hardening to deny AF_ALG and AF_VSOCK sockets in the default AppArmor profile ([#14679](https://github.com/containerd/containerd/pull/14679))
* Fix default AppArmor profile denying signals and ptrace between processes of the same container when profiles are stacked ([#14591](https://github.com/containerd/containerd/pull/14591))
* Fix task state queries timing out while a runc shim is deleting a process ([#14484](https://github.com/containerd/containerd/pull/14484))
* Fix tasks being omitted from task list and get when the shim State call times out ([#14489](https://github.com/containerd/containerd/pull/14489))

#### Snapshotters

* Fix overlay directory removal and rename failures in rootless mode with tmpfs root on Linux 6.6+ ([#14613](https://github.com/containerd/containerd/pull/14613))

Please try out the release binaries and report any issues at
https://github.com/containerd/containerd/issues.

### Contributors

* Maksym Pavlenko
* Sebastiaan van Stijn
* Samuel Karp
* Mike Brown
* Phil Estes
* Akihiro Suda
* Antonio Ojea
* Paweł Gronowski
* Sebastien Tardif
* Tariq Ibrahim
* Wei Fu
* Davanum Srinivas
* Derek McGowan
* Eric Curtin
* Ivan Hell
* Md Tahsin Rahman
* Michael Zappa
* Mykhaylo Sul
* Srinivas Chippagiri
* Tõnis Tiigi
* jony montana
* panadaWall
* psamuelvijay

### Changes
<details><summary>78 commits</summary>
<p>

* Prepare release notes for v2.4.3 ([#14648](https://github.com/containerd/containerd/pull/14648))
  * [`5f0ebb410`](https://github.com/containerd/containerd/commit/5f0ebb41091ea070e643607d4040e2df0901e90a) Prepare release notes for v2.4.3
* runtime/v2: re-resolve stale shim binary path on load ([#14683](https://github.com/containerd/containerd/pull/14683))
  * [`578e217e5`](https://github.com/containerd/containerd/commit/578e217e53ce7c11e945b4d1a14f4ec010f04f94) runtime/v2: re-resolve stale shim binary path on load
* docker: fetch only from hosts with pull capability (backport of f50f9… ([#14660](https://github.com/containerd/containerd/pull/14660))
  * [`4c853b58a`](https://github.com/containerd/containerd/commit/4c853b58ae180478af595483e28865a52c07086e) docker: fetch only from hosts with pull capability
* contrib/apparmor: deny AF_ALG and AF_VSOCK sockets (backport of 29f1191f5, 5e1373098) ([#14679](https://github.com/containerd/containerd/pull/14679))
  * [`72bf9e179`](https://github.com/containerd/containerd/commit/72bf9e1798766a3ba5bfae6e813e5ebd567e9c6e) contrib/apparmor: Deny AF_VSOCK sockets in default container profile
  * [`ed5a2c407`](https://github.com/containerd/containerd/commit/ed5a2c407deaea42fb4340fe829977b8740927c0) contrib/apparmor: Deny AF_ALG sockets in default container profile
* vendor: github.com/go-jose/go-jose/v4 v4.1.7 (security) ([#14653](https://github.com/containerd/containerd/pull/14653))
  * [`970e732c4`](https://github.com/containerd/containerd/commit/970e732c42cbe40b9d2a82c6f240fb91c2c42c09) vendor: github.com/go-jose/go-jose/v4 v4.1.7 (security)
  * [`a1a5e05a5`](https://github.com/containerd/containerd/commit/a1a5e05a51cae31165ea94257e22127612b247c3) vendor: github.com/go-jose/go-jose/v4 v4.1.6 (security)
* go.mod: github.com/moby/sys/user v0.5.1 ([#14652](https://github.com/containerd/containerd/pull/14652))
  * [`c033063ad`](https://github.com/containerd/containerd/commit/c033063ad2cd764b609dc8cf312b8d72ee844cec) go.mod: github.com/moby/sys/user v0.5.1
* go.mod: go.opentelemetry.io/otel v1.47.0 ([#14644](https://github.com/containerd/containerd/pull/14644))
  * [`d6b1d7653`](https://github.com/containerd/containerd/commit/d6b1d76535f0f0f188277e05793c43fcb4b0aa6e) go.mod: go.opentelemetry.io/otel v1.47.0
* cri: Fix image pull progress timeout during unpack ([#14618](https://github.com/containerd/containerd/pull/14618))
  * [`7d02c0d6b`](https://github.com/containerd/containerd/commit/7d02c0d6b573376affd1738b27df7693eaddb4cc) cri: Fix image pull progress timeout during unpack
* overlay: use userxattr on tmpfs when it supports user xattrs ([#14613](https://github.com/containerd/containerd/pull/14613))
  * [`04aa7c14a`](https://github.com/containerd/containerd/commit/04aa7c14afdebde39bf8cf8014cea9c876c72802) overlay: use userxattr on tmpfs when it supports user xattrs
* core/unpack: ignore child mounts when detecting staged layers ([#14594](https://github.com/containerd/containerd/pull/14594))
  * [`bf8ebd33b`](https://github.com/containerd/containerd/commit/bf8ebd33b88926605865ff9036b80f992389e642) core/unpack: ignore child mounts when detecting staged layers
* CI: install kernel-module-extra from image's point release ([#14596](https://github.com/containerd/containerd/pull/14596))
  * [`72f6b0586`](https://github.com/containerd/containerd/commit/72f6b0586f4c0885682f22cc69430e1a2bd32c9a) script/vm: install kernel-modules-extra from the image's point release
* go.mod: keep patch version at lowest possible ([#14376](https://github.com/containerd/containerd/pull/14376))
  * [`1bcec1c10`](https://github.com/containerd/containerd/commit/1bcec1c10fbbd958d2ffb37ebf93c4541a0b7d70) go.mod: keep patch version at lowest possible
* apparmor: allow signals and ptrace for stacked profile peers ([#14591](https://github.com/containerd/containerd/pull/14591))
  * [`7b7e53d0c`](https://github.com/containerd/containerd/commit/7b7e53d0c8887963a208c9b8f16804753565ba16) apparmor: allow signals and ptrace for unconfined stacked peers
* Update NRI to latest (0.12.5) ([#14477](https://github.com/containerd/containerd/pull/14477))
  * [`a70cfce47`](https://github.com/containerd/containerd/commit/a70cfce4732260f51de68240691cc51fdbfada54) update nri to latest
* Update to go1.27.4 and go1.26.11 ([#14544](https://github.com/containerd/containerd/pull/14544))
  * [`c046af2d6`](https://github.com/containerd/containerd/commit/c046af2d632992250fbaece3ddf6992a63598261) Update to go1.27.4 and go1.26.11
* update runc binary to v1.5.3 (security) ([#14564](https://github.com/containerd/containerd/pull/14564))
  * [`37edccf00`](https://github.com/containerd/containerd/commit/37edccf00de4e25991de49c8ac8c02fd66b1aec4) update runc binary to v1.5.3
* sandbox: convert shim metrics errors to native errors ([#14556](https://github.com/containerd/containerd/pull/14556))
  * [`67f33a61f`](https://github.com/containerd/containerd/commit/67f33a61f093c8a906e9c256fa1e6b0a1e718565) sandbox: convert shim metrics errors to native errors
* remotes/docker: close request body when authorization fails ([#14448](https://github.com/containerd/containerd/pull/14448))
  * [`b749b54c5`](https://github.com/containerd/containerd/commit/b749b54c58ac086032f154c1d82665386cc5abbf) remotes/docker: close request body when authorization fails
* runc-shim: don't block State on in-flight Delete ([#14484](https://github.com/containerd/containerd/pull/14484))
  * [`1130a1f4c`](https://github.com/containerd/containerd/commit/1130a1f4c6ad94983d685603e2d1bbf9e3c72c57) runc-shim: don't block State on in-flight Delete
* Revert "fix: propagate `context deadline exceeded` error properly" ([#14489](https://github.com/containerd/containerd/pull/14489))
  * [`172735153`](https://github.com/containerd/containerd/commit/172735153edce22b47e26675500232d59cdef24f) Revert "fix: propagate `context deadline exceeded` error properly"
* vendor: google.golang.org/grpc v1.85.0 ([#14474](https://github.com/containerd/containerd/pull/14474))
  * [`0191ec46d`](https://github.com/containerd/containerd/commit/0191ec46dc34d50e7135f1b71fe6e537b3aed8df) vendor: google.golang.org/grpc v1.85.0
* build(deps): bump github.com/klauspost/compress to 1.20.3 ([#14471](https://github.com/containerd/containerd/pull/14471))
  * [`72453b868`](https://github.com/containerd/containerd/commit/72453b868c862ed689da55dc92f4626bc605abf5) build(deps): bump github.com/klauspost/compress from 1.20.1 to 1.20.3
  * [`fb7714f2f`](https://github.com/containerd/containerd/commit/fb7714f2f8d2405cf21885f77d063349666c4ac9) vendor: github.com/klauspost/compress v1.20.1
* script/setup/install-runc: build runc statically ([#14465](https://github.com/containerd/containerd/pull/14465))
  * [`4d1132afb`](https://github.com/containerd/containerd/commit/4d1132afb4c4f80b54e3a8beeeb02666defc6d4a) script/setup/install-runc: build runc statically
* Drop upgrade tests from 1.7, add 2.3 ([#14456](https://github.com/containerd/containerd/pull/14456))
  * [`f1caf8beb`](https://github.com/containerd/containerd/commit/f1caf8beb24bfc120be16684558ffb13c5aba031) integration: test upgrades from 2.3 and 2.4
  * [`908426850`](https://github.com/containerd/containerd/commit/908426850e97fdfa29bbe5b54427cd44153d91f5) integration: drop upgrade tests from 1.7
* update runhcs to v0.15.0 ([#14450](https://github.com/containerd/containerd/pull/14450))
  * [`de7e85142`](https://github.com/containerd/containerd/commit/de7e851429e531fc47f139966f0740dd5cc7cee1) update runhcs to v0.15.0
* Update to Go 1.27.3 / 1.26.10 ([#14440](https://github.com/containerd/containerd/pull/14440))
  * [`7c96531cd`](https://github.com/containerd/containerd/commit/7c96531cdd7e4e2b323c7be9a9480495832c425b) Update to Go 1.27.3 / 1.26.10
* core/content: Copy: restore support for "-1" as unknown size ([#14435](https://github.com/containerd/containerd/pull/14435))
  * [`ab796e84d`](https://github.com/containerd/containerd/commit/ab796e84d8ffbe60e78028b892aa1d16fd74d4df) core/content: Copy: restore support for "-1" as unknown size
  * [`e7d937989`](https://github.com/containerd/containerd/commit/e7d937989538f09cbb6d2fea6635daa2a237a370) ctr: push-object: check for negative content size
  * [`0f79cf954`](https://github.com/containerd/containerd/commit/0f79cf9541c387d94117a80e782a7a33ea0a0777) remotes: PushHandler: reject negative descriptor sizes
  * [`f36db2de5`](https://github.com/containerd/containerd/commit/f36db2de548d302f4cd27001a55850c1fc28ed88) core/content: WriteBlob: reject negative descriptor sizes
  * [`296989cbb`](https://github.com/containerd/containerd/commit/296989cbb972a30fce54bbc8a045e66b80303798) content/testsuite: specify blob sizes in WriteBlob tests
* cri: record pull progress on request events ([#14428](https://github.com/containerd/containerd/pull/14428))
  * [`ebbaaccbd`](https://github.com/containerd/containerd/commit/ebbaaccbda9d15a0365c01c18ca21edf597e9c8f) cri: record pull progress on request events
* fixes for runtime_platforms migration ([#14400](https://github.com/containerd/containerd/pull/14400))
  * [`4485e55f7`](https://github.com/containerd/containerd/commit/4485e55f7457fcc93e554497243ac87ba23d3720) fixes or runtime_platforms migration
* fixes nil config flakes for spec and runtimeoptions ([#14399](https://github.com/containerd/containerd/pull/14399))
  * [`e2ba25eb4`](https://github.com/containerd/containerd/commit/e2ba25eb4811b1e48044934ff688dc933edbf330) fixes nil config flakes for spec and runtimeoptions
* vendor: golang.org/x/net v0.60.0 (security) ([#14352](https://github.com/containerd/containerd/pull/14352))
  * [`1350ed10d`](https://github.com/containerd/containerd/commit/1350ed10d68320f0f3e944b86b92c4dfdf4791a3) vendor: golang.org/x/net v0.60.0
* workflows: pin runner to ubuntu-24.04 ([#14392](https://github.com/containerd/containerd/pull/14392))
  * [`f2fb510cc`](https://github.com/containerd/containerd/commit/f2fb510cc283418030a0debab02c1885be0cee6b) workflows: pin runner to ubuntu-24.04
* ci: retry limactl start on VM boot failure ([#14390](https://github.com/containerd/containerd/pull/14390))
  * [`430f4ec11`](https://github.com/containerd/containerd/commit/430f4ec1188577d0b1a88fa45f17b6ab82cb5a49) ci: retry limactl start on VM boot failure
* erofs: sync a layer before committing its snapshot ([#14366](https://github.com/containerd/containerd/pull/14366))
  * [`b5a23bb55`](https://github.com/containerd/containerd/commit/b5a23bb553f069400562210ff179c5fdc389b9bf) erofs: add fsync_on_commit to sync a layer before its commit
* script/vm: mask systemd-tmpfiles-clean.timer ([#14384](https://github.com/containerd/containerd/pull/14384))
  * [`590358f84`](https://github.com/containerd/containerd/commit/590358f84879a4b76fcfa5c37b0279e2d51fcdac) script/vm: mask systemd-tmpfiles-clean.timer
</p>
</details>

### Changes from containerd/nri
<details><summary>13 commits</summary>
<p>

* adaptation: do not relay requests to a plugin whose connection is closed ([containerd/nri#338](https://github.com/containerd/nri/pull/338))
  * [`01c96c7`](https://github.com/containerd/nri/commit/01c96c7ec5619313b0ab6d030020e6e8d492ba42) adaptation: do not relay requests to a plugin whose connection is closed
* multiplex: reject frames with oversized payload length ([containerd/nri#327](https://github.com/containerd/nri/pull/327))
  * [`53f1929`](https://github.com/containerd/nri/commit/53f1929c07b9d3c5e9251f613db458959e44defa) multiplex: reject frames with oversized payload length
* minor[version.go]: use ParseUint instead of ParseInt ([containerd/nri#334](https://github.com/containerd/nri/pull/334))
  * [`49f3614`](https://github.com/containerd/nri/commit/49f3614486c8ff085e577d942a53366e81682859) minor[version.go]: use ParseUint instead of ParseInt
* Failure policy ([containerd/nri#329](https://github.com/containerd/nri/pull/329))
  * [`0a7f870`](https://github.com/containerd/nri/commit/0a7f870b35aa577b5316dff3a79209b81cf0f41b) adaptation: add tests for the failure scenarios raised in review
  * [`9ba3d2d`](https://github.com/containerd/nri/commit/9ba3d2d77777d1d3504a508e887e1abea4e978fa) api: apply review wording suggestions to FailurePolicy
  * [`e4785d7`](https://github.com/containerd/nri/commit/e4785d75da51f94bd2fb7bc0cf577c42d9f89d19) api,adaptation,stub: add a per-plugin failure policy
  * [`2e15eef`](https://github.com/containerd/nri/commit/2e15eef7a318c4b144b50a7f790d19ab128b8768) adaptation: factor plugin request error handling into one helper
* replace x/mod semver with local implementation ([containerd/nri#320](https://github.com/containerd/nri/pull/320))
  * [`1365084`](https://github.com/containerd/nri/commit/13650841ee37d69868a3451cbac865c6a473c6b7) replace x/mod semver with local implementation
</p>
</details>

### Dependency Changes

* **github.com/containerd/nri**                                                    v0.12.3 -> v0.12.5
* **github.com/go-jose/go-jose/v4**                                                v4.1.5 -> v4.1.7
* **github.com/klauspost/compress**                                                v1.20.0 -> v1.20.3
* **github.com/moby/sys/user**                                                     v0.4.1 -> v0.5.1
* **go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc**  v0.71.0 -> v0.72.0
* **go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp**                v0.71.0 -> v0.72.0
* **go.opentelemetry.io/contrib/propagators/envcar**                               v0.71.0 -> v0.72.0
* **go.opentelemetry.io/otel**                                                     v1.46.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace**                            v1.46.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc**              v1.46.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp**              v1.46.0 -> v1.47.0
* **go.opentelemetry.io/otel/log**                                                 v1.47.0 **_new_**
* **go.opentelemetry.io/otel/metric**                                              v1.46.0 -> v1.47.0
* **go.opentelemetry.io/otel/sdk**                                                 v1.46.0 -> v1.47.0
* **go.opentelemetry.io/otel/trace**                                               v1.46.0 -> v1.47.0
* **golang.org/x/crypto**                                                          v0.56.0 -> v0.57.0
* **golang.org/x/net**                                                             v0.58.0 -> v0.60.0
* **golang.org/x/term**                                                            v0.45.0 -> v0.46.0
* **golang.org/x/text**                                                            v0.41.0 -> v0.42.0
* **google.golang.org/genproto/googleapis/api**                                    da73d73af1c5 -> 8a89bd6388cc
* **google.golang.org/genproto/googleapis/rpc**                                    da73d73af1c5 -> 8a89bd6388cc
* **google.golang.org/grpc**                                                       v1.83.2 -> v1.85.0

Previous release can be found at [v2.4.2](https://github.com/containerd/containerd/releases/tag/v2.4.2)
### Which file should I download?
* `containerd-<VERSION>-<OS>-<ARCH>.tar.gz`:         ✅Recommended. Dynamically linked with glibc 2.35 (Ubuntu 22.04).
* `containerd-static-<VERSION>-<OS>-<ARCH>.tar.gz`:  Statically linked. Expected to be used on Linux distributions that do not use glibc >= 2.35. Not position-independent.

In addition to containerd, typically you will have to install [runc](https://github.com/opencontainers/runc/releases)
and [CNI plugins](https://github.com/containernetworking/plugins/releases) from their official sites too.

See also the [Getting Started](https://github.com/containerd/containerd/blob/main/docs/getting-started.md) documentation.
