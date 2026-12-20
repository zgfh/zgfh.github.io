来源: https://github.com/containerd/containerd/releases/tag/v2.3.8

# containerd/containerd v2.3.8 Release Notes

Published at: 2026-12-03T05:39:33Z

Welcome to the v2.3.8 release of containerd!

The eighth patch release for containerd 2.3 contains various fixes
and updates.

### Highlights

#### Container Runtime Interface (CRI)

* Fix image pulls being cancelled for no progress while layers are being unpacked ([#14619](https://github.com/containerd/containerd/pull/14619))

#### Image Distribution

* Fix image pulls attempting registry hosts configured without pull capability ([#14661](https://github.com/containerd/containerd/pull/14661))
* Fix image push hanging indefinitely when registry authorization fails ([#14514](https://github.com/containerd/containerd/pull/14514))

#### Image Storage

* Fix regression where content copy rejected "-1" as an unknown size ([#14434](https://github.com/containerd/containerd/pull/14434))

#### Node Resource Interface (NRI)

* Fix container creation being admitted after a required NRI plugin disconnects ([#14687](https://github.com/containerd/containerd/pull/14687))

#### Runtime

* Apply hardening to deny AF_ALG and AF_VSOCK sockets in the default AppArmor profile ([#14680](https://github.com/containerd/containerd/pull/14680))
* Ensure grouped shims receive shutdown when the last active task is deleted ([#14636](https://github.com/containerd/containerd/pull/14636))
* Fix default AppArmor profile denying signals and ptrace between processes of the same container when profiles are stacked ([#14590](https://github.com/containerd/containerd/pull/14590))
* Fix tasks being omitted from task list and get when the shim State call times out ([#14562](https://github.com/containerd/containerd/pull/14562))

#### Snapshotters

* Fix overlay directory removal and rename failures in rootless mode with tmpfs root on Linux 6.6+ ([#14612](https://github.com/containerd/containerd/pull/14612))

Please try out the release binaries and report any issues at
https://github.com/containerd/containerd/issues.

### Contributors

* Sebastiaan van Stijn
* Mike Brown
* Maksym Pavlenko
* Samuel Karp
* Akihiro Suda
* Antonio Ojea
* Phil Estes
* Krisztian Litkey
* Wei Fu
* Damien Grisonnet
* Derek McGowan
* Eshaan Mathur
* Paweł Gronowski
* Sebastien Tardif
* Tariq Ibrahim
* Alan Grosskurth
* AprilNEA
* Arpit Jain
* Aysha Afrah Ziya
* Chris Henzie
* Hsiu-Chi Tsai
* Ivan Hell
* Lola Delannoy
* Mitch Fultz
* Mykhaylo Sul
* Tõnis Tiigi
* jony montana
* ningmingxiao
* panadaWall
* psamuelvijay

### Changes
<details><summary>73 commits</summary>
<p>

* Prepare release notes for v2.3.8 ([#14656](https://github.com/containerd/containerd/pull/14656))
  * [`8d07db4c2`](https://github.com/containerd/containerd/commit/8d07db4c296a208512b7e7638f906322840527a1) Prepare release notes for v2.3.8
* vendor: github.com/containerd/nri v0.12.5 ([#14687](https://github.com/containerd/containerd/pull/14687))
  * [`8c079c985`](https://github.com/containerd/containerd/commit/8c079c9850d5032c3d3fc9fb5fd0050c22139abf) vendor: github.com/containerd/nri v0.12.5
* ci: run node e2e against a matrix of supported Kubernetes releases and main ([#14642](https://github.com/containerd/containerd/pull/14642))
  * [`e2b33bfcf`](https://github.com/containerd/containerd/commit/e2b33bfcf22db003269c6cc4c8c8b369441ee287) ci: run node e2e against a matrix of supported Kubernetes releases and main
* docker: fetch only from hosts with pull capability (backport of f50f9… ([#14661](https://github.com/containerd/containerd/pull/14661))
  * [`83d6ab091`](https://github.com/containerd/containerd/commit/83d6ab091e42a0431bf7e08d76addafe032897dc) docker: fetch only from hosts with pull capability
* contrib/apparmor: deny AF_ALG and AF_VSOCK sockets (backport of 29f1191f5, 5e1373098) ([#14680](https://github.com/containerd/containerd/pull/14680))
  * [`08067deee`](https://github.com/containerd/containerd/commit/08067deeeef3103f98104f981e8757fa2e11b35d) contrib/apparmor: Deny AF_VSOCK sockets in default container profile
  * [`1611e11c1`](https://github.com/containerd/containerd/commit/1611e11c133447e2157c878155eb1295e0381d40) contrib/apparmor: Deny AF_ALG sockets in default container profile
* go.mod: otel v1.47.0, klauspost/compress v1.20.2, moby/sys/user v0.5.1, x/net v0.60.0;  update Go to 1.26.11 ([#14645](https://github.com/containerd/containerd/pull/14645))
  * [`f14376393`](https://github.com/containerd/containerd/commit/f143763931b9533e5b459810469c1821a53471fa) vendor: github.com/go-jose/go-jose/v4 v4.1.7 (security)
  * [`61c9fc743`](https://github.com/containerd/containerd/commit/61c9fc7438bf364958ff355b37b171f031424184) vendor: github.com/go-jose/go-jose/v4 v4.1.6 (security)
  * [`247e757c7`](https://github.com/containerd/containerd/commit/247e757c732d2cfb117ad5a379dfad3993efa9e2) vendor: github.com/go-jose/go-jose/v4 v4.1.5
  * [`43f973330`](https://github.com/containerd/containerd/commit/43f9733303113f6fa1ab173bd73b67c4eb5b7a40) go.mod: github.com/moby/sys/user v0.5.1
  * [`7930c2fb9`](https://github.com/containerd/containerd/commit/7930c2fb9d9ea5af41668d897af60e203a2f3bd4) update to go1.26.11
  * [`6f7be0a9a`](https://github.com/containerd/containerd/commit/6f7be0a9a11341ec2e9aa73c593b112bd4212248) go.mod: golang.org/x/net v0.60.0
  * [`042df88f7`](https://github.com/containerd/containerd/commit/042df88f7ba1a3e8c14b13f45fc5dce815c99268) go.mod: github.com/moby/sys/user v0.4.1
  * [`54d21af33`](https://github.com/containerd/containerd/commit/54d21af3381c3f28878ba58a7431c2a09db07c04) pkg/oci: update TestOpenUserFileCapsReads to use newlined data
  * [`df8d213e7`](https://github.com/containerd/containerd/commit/df8d213e762c2f22a0df5d1374210b4e6af1fb04) go.mod: github.com/klauspost/compress v1.20.2
  * [`3c87846c3`](https://github.com/containerd/containerd/commit/3c87846c33031adb1bc6feb040615027e873ad6e) go.mod: go.opentelemetry.io/otel v1.47.0
* runtime: invoke Shutdown after every task deletion ([#14636](https://github.com/containerd/containerd/pull/14636))
  * [`6522ca252`](https://github.com/containerd/containerd/commit/6522ca252c8416a31341572c26b3dc8753b32b88) runtime: invoke Shutdown after every task deletion
* cri: Fix image pull progress timeout during unpack ([#14619](https://github.com/containerd/containerd/pull/14619))
  * [`463648b35`](https://github.com/containerd/containerd/commit/463648b35063795b6ae2fe3e7bc58905113dc427) cri: Fix image pull progress timeout during unpack
* overlay: use userxattr on tmpfs when it supports user xattrs ([#14612](https://github.com/containerd/containerd/pull/14612))
  * [`5776000a4`](https://github.com/containerd/containerd/commit/5776000a42d31f0b0e1444d63a2b06abd8d205ab) overlay: use userxattr on tmpfs when it supports user xattrs
* update runc binary to v1.5.3 (security) ([#14563](https://github.com/containerd/containerd/pull/14563))
  * [`e3bab44e8`](https://github.com/containerd/containerd/commit/e3bab44e895cf5f24a35b397e48b81ccd4e8089f) update runc binary to v1.5.3
* apparmor: allow signals and ptrace for stacked profile peers ([#14590](https://github.com/containerd/containerd/pull/14590))
  * [`f4cc0fbaf`](https://github.com/containerd/containerd/commit/f4cc0fbaf6273dbf4f2bb994bfaa4faabc5351f0) apparmor: allow signals and ptrace for unconfined stacked peers
* Revert "fix: propagate `context deadline exceeded` error properly" ([#14562](https://github.com/containerd/containerd/pull/14562))
  * [`72ef08a68`](https://github.com/containerd/containerd/commit/72ef08a68637d9b6cadae3aa410363100db28bd8) Revert "fix: propagate `context deadline exceeded` error properly"
* CI: install kernel-module-extra from image's point release ([#14597](https://github.com/containerd/containerd/pull/14597))
  * [`1d32ab348`](https://github.com/containerd/containerd/commit/1d32ab348bb5494734b59d48b62a322adffa85d1) script/vm: install kernel-modules-extra from the image's point release
* Backport metrics fixes to pass e2e tests ([#14583](https://github.com/containerd/containerd/pull/14583))
  * [`417abe58d`](https://github.com/containerd/containerd/commit/417abe58d60276f17ec618eb47d0334d76afb553) cri: fix container_start_time_seconds unit conversion
  * [`055e974ed`](https://github.com/containerd/containerd/commit/055e974ed9b12758016a7c380aafd86a5c0f0606) cri: skip failed container instead of dropping entire sandbox metrics
* vendor: github.com/containerd/imgcrypt/v2 v2.0.3 ([#14357](https://github.com/containerd/containerd/pull/14357))
  * [`e4d1689b2`](https://github.com/containerd/containerd/commit/e4d1689b2c2c5611ff37b5b59307387c19bd7704) [release/2.3] vendor: github.com/containerd/imgcrypt/v2 v2.0.3
* sandbox: convert shim metrics errors to native errors ([#14555](https://github.com/containerd/containerd/pull/14555))
  * [`feeed2495`](https://github.com/containerd/containerd/commit/feeed2495e04972880d3caeaa847c3dabae86b20) sandbox: convert shim metrics errors to native errors
* remotes/docker: close request body when authorization fails ([#14514](https://github.com/containerd/containerd/pull/14514))
  * [`d06b904a8`](https://github.com/containerd/containerd/commit/d06b904a888a6cadd91bbac7254a321f6358f0aa) remotes/docker: close request body when authorization fails
* overlay: don't override a configured index mount option ([#14492](https://github.com/containerd/containerd/pull/14492))
  * [`b751a46e6`](https://github.com/containerd/containerd/commit/b751a46e65e59d876c1e9d882532e82450d47dbd) overlay: don't override a configured index mount option
* integration: test upgrades from 2.2 into 2.3 ([#14449](https://github.com/containerd/containerd/pull/14449))
  * [`ad422ea2f`](https://github.com/containerd/containerd/commit/ad422ea2fd9a2b42b00f48b12b2e332ca2e75d82) integration: test upgrades from 2.2 into 2.3
* update runhcs to v0.15.0 ([#14451](https://github.com/containerd/containerd/pull/14451))
  * [`7708b8e4f`](https://github.com/containerd/containerd/commit/7708b8e4f9a3b163919df3dab1ce2853614598cb) update runhcs to v0.15.0
* go.mod: keep patch version at lowest possible ([#14377](https://github.com/containerd/containerd/pull/14377))
  * [`a1d90f463`](https://github.com/containerd/containerd/commit/a1d90f4632f5098f468c7640a39c4469b1e9ed9b) go.mod: keep patch version at lowest possible
* core/content: Copy: restore support for "-1" as unknown size ([#14434](https://github.com/containerd/containerd/pull/14434))
  * [`909c6069b`](https://github.com/containerd/containerd/commit/909c6069b5bd503342f31a5e9eb4fc4ddde3a06a) core/content: Copy: restore support for "-1" as unknown size
  * [`046c6ec7f`](https://github.com/containerd/containerd/commit/046c6ec7f4da68d9916bfda59712d3ff281466c0) ctr: push-object: check for negative content size
  * [`a0da4a90c`](https://github.com/containerd/containerd/commit/a0da4a90c575b7bf37f466a3dc3040ecb18b3322) remotes: PushHandler: reject negative descriptor sizes
  * [`5ae952b7f`](https://github.com/containerd/containerd/commit/5ae952b7fbbbad7ebb4fe83ad0b3b156ddd6cdf8) core/content: WriteBlob: reject negative descriptor sizes
  * [`a7c144011`](https://github.com/containerd/containerd/commit/a7c1440113a5895bea9f17fe9b8337ee49fd413c) content/testsuite: specify blob sizes in WriteBlob tests
* fixes for runtime_platforms migration ([#14421](https://github.com/containerd/containerd/pull/14421))
  * [`de725ba9c`](https://github.com/containerd/containerd/commit/de725ba9c350ba842e916ac59bcf4c00316d707c) fixes or runtime_platforms migration
* pkg/archive: reject out-of-range device numbers in layer headers ([#13793](https://github.com/containerd/containerd/pull/13793))
  * [`b14440f37`](https://github.com/containerd/containerd/commit/b14440f379de9da421e2bfdc0e54b886f024be7d) pkg/archive: reject out-of-range device numbers in layer headers
* fixes nil config flakes for spec and runtimeoptions ([#14404](https://github.com/containerd/containerd/pull/14404))
  * [`cec6b814d`](https://github.com/containerd/containerd/commit/cec6b814d47a7d321aef8f45b40027b08e7306af) fixes nil config flakes for spec and runtimeoptions
* erofs: add fsync_on_commit to sync a layer before its commit ([#14397](https://github.com/containerd/containerd/pull/14397))
  * [`d31af63df`](https://github.com/containerd/containerd/commit/d31af63df1308ad5ef4a150cdba4457c3218e041) erofs: add fsync_on_commit to sync a layer before its commit
* workflows: pin runner to ubuntu-24.04 ([#14393](https://github.com/containerd/containerd/pull/14393))
  * [`64e2c0f05`](https://github.com/containerd/containerd/commit/64e2c0f058d63fe0cc7c39fb59a864ecf3e57941) workflows: pin runner to ubuntu-24.04
* ci: retry limactl start on VM boot failure ([#14387](https://github.com/containerd/containerd/pull/14387))
  * [`58779d02a`](https://github.com/containerd/containerd/commit/58779d02af90fa70f657e7e051a5c4b166b53fd4) ci: retry limactl start on VM boot failure
* script/vm: mask systemd-tmpfiles-clean.timer ([#14385](https://github.com/containerd/containerd/pull/14385))
  * [`dae1d497a`](https://github.com/containerd/containerd/commit/dae1d497aa7f8c5fad0c88f7df6d2c656709ad89) script/vm: mask systemd-tmpfiles-clean.timer
</p>
</details>

### Changes from containerd/nri
<details><summary>64 commits</summary>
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
* update plugins to current NRI version ([containerd/nri#315](https://github.com/containerd/nri/pull/315))
  * [`420e081`](https://github.com/containerd/nri/commit/420e0816e664ed282729ef27ccb97142abbe54d9) update plugins to current NRI version
* examples: update for current NRI and cgroups versions ([containerd/nri#314](https://github.com/containerd/nri/pull/314))
  * [`492ff6c`](https://github.com/containerd/nri/commit/492ff6c638c23fca8f717dc8411fdcb7c0d11763) examples: update for current NRI and cgroups versions
* chore(deps): plugins/differ bump github.com/r3labs/diff/v3 v3.0.2, github.com/goccy/go-yaml v1.13.7 ([containerd/nri#313](https://github.com/containerd/nri/pull/313))
  * [`d02a067`](https://github.com/containerd/nri/commit/d02a067a3ec950dc8518541cfda9c0c0003e2807) chore(deps): plugins/differ bump github.com/goccy/go-yaml v1.13.7
  * [`b0ac9aa`](https://github.com/containerd/nri/commit/b0ac9aaf6e62115b800af763cc1ceeb1b0f18034) chore(deps): plugins/differ bump github.com/r3labs/diff/v3 v3.0.2
* chore(deps): bump google.golang.org/grpc v1.65.1 ([containerd/nri#312](https://github.com/containerd/nri/pull/312))
  * [`8db1158`](https://github.com/containerd/nri/commit/8db1158c84ffa2e8bd619a3b9eb8ac4e723567c7) chore(deps): bump google.golang.org/grpc v1.65.1
* chore(deps): bump sigs.k8s.io/yaml v1.5.0 ([containerd/nri#311](https://github.com/containerd/nri/pull/311))
  * [`98d54e5`](https://github.com/containerd/nri/commit/98d54e58757f0115de07002c99c1a14d4b7a6257) chore(deps): bump sigs.k8s.io/yaml v1.5.0
* rewrite tests without ginkgo ([containerd/nri#309](https://github.com/containerd/nri/pull/309))
  * [`6ed16f8`](https://github.com/containerd/nri/commit/6ed16f86951e83cbbf3825eda9daa3d4eb5eba8f) pkg/net/multiplex: rewrite tests without ginkgo
  * [`5e53b31`](https://github.com/containerd/nri/commit/5e53b31afb6eeb828ca16fb33c6776f36c1832ab) pkg/adaptation: rewrite tests without ginkgo
  * [`f0edf67`](https://github.com/containerd/nri/commit/f0edf671ace63980107bb95fa0802b5b67b26e1e) pkg/runtime-tools/generate: rewrite tests without ginkgo
* fix(adaptation): record sysctl removal markers in Linux.Sysctl ([containerd/nri#300](https://github.com/containerd/nri/pull/300))
  * [`f02bd69`](https://github.com/containerd/nri/commit/f02bd695ad3d18372a578db613836c2d88df9c3a) fix(adaptation): record sysctl removal markers in Linux.Sysctl
* ci: update actions, pin actions by sha, and apply zizmor fixes, and update to ubuntu 26.04 ([containerd/nri#306](https://github.com/containerd/nri/pull/306))
  * [`d952523`](https://github.com/containerd/nri/commit/d952523c228ec8120116837245720d14a84814d0) ci: update to ubuntu-26.04
  * [`d58850c`](https://github.com/containerd/nri/commit/d58850caa8cd24ca33893dc543852dfe49e1596f) ci: pin all actions by sha
  * [`8d07299`](https://github.com/containerd/nri/commit/8d0729900bcf9f09c1e08b8c0641ac1252d0b4d7) ci: set default permissions, concurrency, and fix zizmor linting
  * [`b54c44f`](https://github.com/containerd/nri/commit/b54c44fb715a67278294f4b390d241034688c54c) ci: update codespell-project/actions-codespell@v2.2
  * [`c2b379f`](https://github.com/containerd/nri/commit/c2b379ff45193e226bc05e3b0309b1f6d1320340) ci: update github/codeql-action v4.37.7
  * [`de3aa56`](https://github.com/containerd/nri/commit/de3aa56e53c9a1cb05e16d0da866258b61f218a3) ci: update sigstore/cosign-installer@v4.1.2
  * [`6597f73`](https://github.com/containerd/nri/commit/6597f73197f3be16f806d660459a7fedaf4a4798) ci: update golangci/golangci-lint-action@v9.3.0
  * [`3d0359b`](https://github.com/containerd/nri/commit/3d0359bc626aa753952db6a4be6e27f5b777903b) ci: update docker actions
  * [`ebdebf6`](https://github.com/containerd/nri/commit/ebdebf68ef55b29478e421b0dd0686ce8b15589d) ci: update actions/setup-go@v7.0.0
  * [`2a66ab2`](https://github.com/containerd/nri/commit/2a66ab245d06f969e8e5f723e51936b016f00e1e) ci: update actions/checkout@v7.0.1
  * [`3bfe8b2`](https://github.com/containerd/nri/commit/3bfe8b27fa62cb0c25a83de7d741350e05c00a40) ci: use reusable install-go action
* chore(deps):  go.yaml.in/yaml/v3 v3.0.5, testify v1.12.1, logrus v1.9.4 ([containerd/nri#308](https://github.com/containerd/nri/pull/308))
  * [`9120181`](https://github.com/containerd/nri/commit/912018159cd10a0bf68269c6e6308916287041c1) chore(deps): github.com/sirupsen/logrus v1.9.4
  * [`081b62d`](https://github.com/containerd/nri/commit/081b62d134fe33bc0b926cceb2914f1412da70fc) chore(deps): github.com/stretchr/testify v1.12.1
  * [`1a657cf`](https://github.com/containerd/nri/commit/1a657cf628578b8221345dac2d028a183e415829) chore(deps): go.yaml.in/yaml/v3 v3.0.5
* ci: declare contents: read on ci.yml and codespell.yml ([containerd/nri#296](https://github.com/containerd/nri/pull/296))
  * [`925060e`](https://github.com/containerd/nri/commit/925060e9079425122c8f70968bfdf5e071661e2e) ci: declare contents: read on ci.yml and codespell.yml
* docs: add context to nri image keys ([containerd/nri#307](https://github.com/containerd/nri/pull/307))
  * [`03cfa9c`](https://github.com/containerd/nri/commit/03cfa9c2ba28faa83cc30ea979992d1b694bfb17) docs: add context to nri image keys
* api,adaptation: add container image info ([containerd/nri#302](https://github.com/containerd/nri/pull/302))
  * [`6327012`](https://github.com/containerd/nri/commit/632701238ecc4681d9e88efad79c83b53afaacd5) api,adaptation: add container image info
* Remove dependency on `github.com/opencontainers/runtime-tools` ([containerd/nri#305](https://github.com/containerd/nri/pull/305))
  * [`6113b94`](https://github.com/containerd/nri/commit/6113b94b794d8801dd5358d43e3ec59af6031844) Remove dependency on `github.com/opencontainers/runtime-tools`
  * [`a673378`](https://github.com/containerd/nri/commit/a6733780ad22adf81dd3b71e5a27966c00987ac0) fix linting
* replace uses of deprecated gopkg.in/yaml.v3 module ([containerd/nri#293](https://github.com/containerd/nri/pull/293))
  * [`8c90b09`](https://github.com/containerd/nri/commit/8c90b09def280c839d3a3bf56faafdec5ef58bda) replace uses of deprecated gopkg.in/yaml.v3 module
* adaptation: avoid holding lock across runtime update callback ([containerd/nri#301](https://github.com/containerd/nri/pull/301))
  * [`55afaa2`](https://github.com/containerd/nri/commit/55afaa25d2d7827cd51841a5cc2f09981544b894) adaptation: avoid holding lock across runtime update callback
* docs: Fix typo in containerd config for default validator. ([containerd/nri#297](https://github.com/containerd/nri/pull/297))
  * [`b7e479f`](https://github.com/containerd/nri/commit/b7e479f52f51be794ff24af3a5103f7db47ce08d) docs: Fix typo in containerd config for default validator.
* Fix .gitignore ([containerd/nri#290](https://github.com/containerd/nri/pull/290))
  * [`0d37892`](https://github.com/containerd/nri/commit/0d37892494085e17e266a7643d8ac37fe6e7eea1) fix .gitignore to include info/none
  * [`0a92ac9`](https://github.com/containerd/nri/commit/0a92ac958717b461fbf43d76fd56e0de6eef3115) delete manually-added none file
</p>
</details>

### Dependency Changes

* **github.com/ProtonMail/go-crypto**                                              v1.4.1 **_new_**
* **github.com/cloudflare/circl**                                                  v1.6.3 **_new_**
* **github.com/containerd/imgcrypt/v2**                                            v2.0.2 -> v2.0.3
* **github.com/containerd/nri**                                                    v0.12.0 -> v0.12.5
* **github.com/containers/ocicrypt**                                               v1.2.1 -> v1.3.2
* **github.com/felixge/httpsnoop**                                                 v1.0.4 -> v1.1.0
* **github.com/go-jose/go-jose/v4**                                                v4.1.4 -> v4.1.7
* **github.com/go-logr/logr**                                                      v1.4.3 -> v1.4.4
* **github.com/grpc-ecosystem/grpc-gateway/v2**                                    v2.28.0 -> v2.30.0
* **github.com/klauspost/compress**                                                v1.18.5 -> v1.20.2
* **github.com/miekg/pkcs11**                                                      v1.1.1 -> v1.1.2
* **github.com/moby/sys/user**                                                     v0.4.0 -> v0.5.1
* **github.com/smallstep/pkcs7**                                                   v0.1.1 -> v0.2.1
* **github.com/stretchr/testify**                                                  v1.11.1 -> v1.12.1
* **go.opentelemetry.io/contrib/instrumentation/google.golang.org/grpc/otelgrpc**  v0.68.0 -> v0.72.0
* **go.opentelemetry.io/contrib/instrumentation/net/http/otelhttp**                v0.68.0 -> v0.72.0
* **go.opentelemetry.io/otel**                                                     v1.44.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace**                            v1.43.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracegrpc**              v1.43.0 -> v1.47.0
* **go.opentelemetry.io/otel/exporters/otlp/otlptrace/otlptracehttp**              v1.43.0 -> v1.47.0
* **go.opentelemetry.io/otel/log**                                                 v1.47.0 **_new_**
* **go.opentelemetry.io/otel/metric**                                              v1.44.0 -> v1.47.0
* **go.opentelemetry.io/otel/sdk**                                                 v1.44.0 -> v1.47.0
* **go.opentelemetry.io/otel/trace**                                               v1.44.0 -> v1.47.0
* **go.opentelemetry.io/proto/otlp**                                               v1.10.0 -> v1.11.0
* **go.yaml.in/yaml/v3**                                                           v3.0.5 **_new_**
* **golang.org/x/crypto**                                                          v0.55.0 -> v0.57.0
* **golang.org/x/mod**                                                             v0.38.0 -> v0.41.0
* **golang.org/x/net**                                                             v0.58.0 -> v0.60.0
* **golang.org/x/sync**                                                            v0.22.0 -> v0.23.0
* **golang.org/x/sys**                                                             v0.47.0 -> v0.48.0
* **golang.org/x/term**                                                            v0.45.0 -> v0.46.0
* **golang.org/x/text**                                                            v0.41.0 -> v0.42.0
* **google.golang.org/genproto/googleapis/api**                                    3dc84a4a5aaa -> 8a89bd6388cc
* **google.golang.org/genproto/googleapis/rpc**                                    3dc84a4a5aaa -> 8a89bd6388cc
* **google.golang.org/protobuf**                                                   f2248ac996af -> v1.36.12

Previous release can be found at [v2.3.7](https://github.com/containerd/containerd/releases/tag/v2.3.7)
### Which file should I download?
* `containerd-<VERSION>-<OS>-<ARCH>.tar.gz`:         ✅Recommended. Dynamically linked with glibc 2.35 (Ubuntu 22.04).
* `containerd-static-<VERSION>-<OS>-<ARCH>.tar.gz`:  Statically linked. Expected to be used on Linux distributions that do not use glibc >= 2.35. Not position-independent.

In addition to containerd, typically you will have to install [runc](https://github.com/opencontainers/runc/releases)
and [CNI plugins](https://github.com/containernetworking/plugins/releases) from their official sites too.

See also the [Getting Started](https://github.com/containerd/containerd/blob/main/docs/getting-started.md) documentation.
