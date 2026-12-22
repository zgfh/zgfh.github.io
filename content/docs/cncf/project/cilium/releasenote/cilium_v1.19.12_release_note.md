来源: https://github.com/cilium/cilium/releases/tag/v1.19.12

# cilium/cilium v1.19.12 Release Notes

Published at: 2026-12-17T11:12:02Z

Summary of Changes
------------------

**Minor Changes:**
* clustermesh-apiserver: add http listener timeouts (Backport PR cilium/cilium#50769, Upstream PR cilium/cilium#50650, @brb)
* http: Updated HTTP servers with timeouts and header limits. (Backport PR cilium/cilium#50554, Upstream PR cilium/cilium#50434, @nathanjsweet)

**Bugfixes:**
* datapath: Fix masquerade IP selection with route-discovered node addresses (Backport PR cilium/cilium#50097, Upstream PR cilium/cilium#46843, @tsotne95)
* envoy: drain proxy completions on cancellation and early errors (Backport PR cilium/cilium#50729, Upstream PR cilium/cilium#49489, @jrajahalme)
* Fix a bug that could cause the WireGuard ingress strict mode feature to become inefficient when the `--enable-identity-mark` flag is explicitly unset. (Backport PR cilium/cilium#50769, Upstream PR cilium/cilium#50295, @pchaigno)
* Fix bug in identity-management-mode set to operator or both (beta) where the Operator does not allocate identities properly, which could result in Endpoints having identities whose labels were overwritten. (Backport PR cilium/cilium#50215, Upstream PR cilium/cilium#50160, @christarazi)
* Fix Hubble flow log exporters retaining stale L7 fields from previous flows. (Backport PR cilium/cilium#50554, Upstream PR cilium/cilium#49736, @2tefan)
* Fix issue in StateDB impacting the load-balancer sub-system where during the start of the agent load-balancing BPF state may have been temporarily pruned before being reapplied which may have caused short temporary disruption to service traffic. (Backport PR cilium/cilium#50166, Upstream PR cilium/cilium#50148, @joamaki)
* Fix missing remote health and ingress IPs in WireGuard AllowedIP lists on IPv6-only clusters with native routing. (cilium/cilium#50375, @rgo3)
* Fix unintended socket termination when a backend is removed from one service but remains alive and in use by another. (Backport PR cilium/cilium#50266, Upstream PR cilium/cilium#49936, @ysksuzuki)
* Fixes an issue with route attachment validation where a route is deemed invalid because it's kind is not allowed by the parent but is still programmed. (Backport PR cilium/cilium#50475, Upstream PR cilium/cilium#49981, @0xch4z)
* Fixes cilium-agent crash due to malformed policy CIDR rules (Backport PR cilium/cilium#50433, Upstream PR cilium/cilium#50346, @fristonio)
* gateway-api: Fix HTTPRoute retry rules so that configured status-code and connection-error retries are actually applied. (Backport PR cilium/cilium#50352, Upstream PR cilium/cilium#46433, @markwitz)
* healthz: Don't dereference a nil local node in kube-proxy healthz (Backport PR cilium/cilium#50352, Upstream PR cilium/cilium#50235, @jakubno)
* ipcache: Check for cancellation before waiting for a revision (Backport PR cilium/cilium#50769, Upstream PR cilium/cilium#50574, @mhofstetter)
* ipsec: Skip no-op XFRM policy updates (Backport PR cilium/cilium#50097, Upstream PR cilium/cilium#49883, @sjohnsonpal)
* Make the BIG TCP tunnel probe more resilient to kernel bugs (Backport PR cilium/cilium#50215, Upstream PR cilium/cilium#50087, @gentoo-root)
* Restore ingress IPs from k8s / local node as a backup when they may be missing from the ipcache. (Backport PR cilium/cilium#50729, Upstream PR cilium/cilium#47360, @jrajahalme)
* Skip seeding xDS cache if the resource table is empty (Backport PR cilium/cilium#50215, Upstream PR cilium/cilium#49852, @paulpal1)
* Validate port ranges on policy ingestion and at Envoy network policy generation to avoid Envoy NACKs. Surface Envoy NACK errors in CEP status.log. (Backport PR cilium/cilium#50729, Upstream PR cilium/cilium#50243, @jrajahalme)

**CI Changes:**
* .github, contrib: Turn off etcd fsync in kind clusters (Backport PR cilium/cilium#50352, Upstream PR cilium/cilium#50308, @aanm)
* .github: Retry the Go proxy before falling back to direct (Backport PR cilium/cilium#49989, Upstream PR cilium/cilium#49817, @aanm)
* ci: conditional on registry authentication (Backport PR cilium/cilium#50138, Upstream PR cilium/cilium#47037, @Artyop)
* ci: Fix the Docker Hub check in the release digest step (Backport PR cilium/cilium#49989, Upstream PR cilium/cilium#49810, @aanm)
* ci: preload LVH images from the runner host (Backport PR cilium/cilium#50352, Upstream PR cilium/cilium#49729, @bogdankrasko)
* ci: Read the Hubble CLI job's kind config from KIND_CONFIG (Backport PR cilium/cilium#50352, Upstream PR cilium/cilium#50280, @aanm)
* ci: reverse logic for docker auth requirement (Backport PR cilium/cilium#50138, Upstream PR cilium/cilium#47081, @Artyop)
* ci: Update docs-builder references for existing images (Backport PR cilium/cilium#49989, Upstream PR cilium/cilium#50059, @aanm)
* ci: use versioned Ubuntu 26 runners (Backport PR cilium/cilium#50483, Upstream PR cilium/cilium#49623, @bogdankrasko)
* Fix strict egress settings for relevant workflows (Backport PR cilium/cilium#50788, Upstream PR cilium/cilium#50625, @rgo3)
* gha, contrib: Patch agnhost porter for netpol SCTP probes (Backport PR cilium/cilium#49989, Upstream PR cilium/cilium#50083, @aanm)
* gha/e2e-upgrade: gate the after-agent-restart conn-disrupt check (Backport PR cilium/cilium#49989, Upstream PR cilium/cilium#47440, @aanm)
* gha: Allow the runner's Actions range on EKS clusters (Backport PR cilium/cilium#50215, Upstream PR cilium/cilium#49831, @aanm)
* gha: Don't fail artifact merges on source deletion errors (Backport PR cilium/cilium#50097, Upstream PR cilium/cilium#50080, @aanm)
* gha: Fail EKS matrix filtering when the AWS call fails (Backport PR cilium/cilium#50663, Upstream PR cilium/cilium#50242, @aanm)
* gha: Fix silent failures in Ariane-dispatched workflows (Backport PR cilium/cilium#49989, Upstream PR cilium/cilium#49619, @aanm)
* gha: let Cluster Mesh upgrade workflow wait for helm install to finish (Backport PR cilium/cilium#50769, Upstream PR cilium/cilium#50501, @giorio94)
* gha: replace actions-app-token with create-github-app-token (Backport PR cilium/cilium#50663, Upstream PR cilium/cilium#50654, @aanm)
* gha: retry cert-manager CRD download in conformance clustermesh workflow (Backport PR cilium/cilium#50380, Upstream PR cilium/cilium#50369, @giorio94)
* gha: Retry kubectl calls right after cluster creation (Backport PR cilium/cilium#50097, Upstream PR cilium/cilium#49830, @aanm)
* gha: Retry the runner IP lookup and the gcloud token exchange (Backport PR cilium/cilium#49989, Upstream PR cilium/cilium#49815, @aanm)
* gha: Use local external targets in ztunnel E2E workflow (Backport PR cilium/cilium#50769, Upstream PR cilium/cilium#50378, @aanm)
* test/helpers: allowlist renamed leader-election lease-lock retrieval error (Backport PR cilium/cilium#50769, Upstream PR cilium/cilium#47249, @aanm)
* test: Wait for the testds DaemonSet before reading backend pod IPs (Backport PR cilium/cilium#50769, Upstream PR cilium/cilium#48616, @christarazi)

**Misc Changes:**
* chore(deps): update all-dependencies (v1.19) (cilium/cilium#50189, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.19) (cilium/cilium#50519, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.19) (cilium/cilium#50684, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50190, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50196, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50327, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50521, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50685, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50693, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50711, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.19) (cilium/cilium#50803, @cilium-renovate[bot])
* chore(deps): update cilium/cilium-cli digest to ff1bd4e (v1.19) (cilium/cilium#50518, @cilium-renovate[bot])
* chore(deps): update dependency cilium/little-vm-helper to v0.0.34 (v1.19) (cilium/cilium#50333, @cilium-renovate[bot])
* chore(deps): update dependency cilium/little-vm-helper to v0.0.35 (v1.19) (cilium/cilium#50387, @cilium-renovate[bot])
* chore(deps): update dependency mfridman/protoc-gen-go-json to v1.8.0 (v1.19) (cilium/cilium#50388, @cilium-renovate[bot])
* chore(deps): update dependency semver to v3.1.3 [security] (v1.19) (cilium/cilium#50398, @cilium-renovate[bot])
* chore(deps): update gcr.io/distroless/static:nonroot docker digest to 8ce6dd8 (v1.19) (cilium/cilium#50201, @cilium-renovate[bot])
* chore(deps): update module github.com/go-openapi/swag/yamlutils to v0.27.1 [security] (v1.19) (cilium/cilium#50674, @cilium-renovate[bot])
* chore(deps): update stable lvh-images (v1.19) (patch) (cilium/cilium#50683, @cilium-renovate[bot])
* ci: expand use of versioned runner variables (Backport PR cilium/cilium#50537, Upstream PR cilium/cilium#50414, @bogdankrasko)
* docs(ztunnel): add built-in CA limitations (Backport PR cilium/cilium#50097, Upstream PR cilium/cilium#49868, @rgo3)
* docs: Add security considerations for LB-IPAM pools management (Backport PR cilium/cilium#50433, Upstream PR cilium/cilium#50109, @pippolo84)
* fix(deps): update k8s.io patch updates stable to v0.35.11 (v1.19) (cilium/cilium#50520, @cilium-renovate[bot])
* fix(deps): update module golang.org/x/net to v0.64.0 [security] (v1.19) (cilium/cilium#50643, @cilium-renovate[bot])
* minor fixes in the development process tooling (Backport PR cilium/cilium#50490, Upstream PR cilium/cilium#48485, @kaworu)
* Revert "ciliumenvoyconfig: skip empty initial xDS updates" (Backport PR cilium/cilium#50352, Upstream PR cilium/cilium#50249, @aanm)
* Update auto-merge-trusted-deps (v1.19) (cilium/cilium#50257, @cilium-renovate[bot])
* Validate IP pool names from annotations and Driver Device configuration (Backport PR cilium/cilium#50371, Upstream PR cilium/cilium#50157, @pippolo84)

**Other Changes:**
* install: Update image digests for v1.19.11 (cilium/cilium#50066, @cilium-release-bot[bot])
* proxy: Bump envoy version to v1.39.x (cilium/cilium#50129, @sayboras)
* v1.19: Revert "bpf: Recreate ingress CT entry if proxy_redirect is stale" (cilium/cilium#50279, @pchaigno)


## Docker Manifests

### cilium

`docker.io/cilium/cilium:v1.19.12@sha256:399b1b1ce05dd902d6aca409b8eba2d146498d7017963ff7b256f4d33f52687a`
`quay.io/cilium/cilium:v1.19.12@sha256:399b1b1ce05dd902d6aca409b8eba2d146498d7017963ff7b256f4d33f52687a`

### clustermesh-apiserver

`docker.io/cilium/clustermesh-apiserver:v1.19.12@sha256:0feefebf3845b6c9f575d2e1d9b221da2bbfcdbe5a44ad4676724a7cfcf4d06c`
`quay.io/cilium/clustermesh-apiserver:v1.19.12@sha256:0feefebf3845b6c9f575d2e1d9b221da2bbfcdbe5a44ad4676724a7cfcf4d06c`

### docker-plugin

`docker.io/cilium/docker-plugin:v1.19.12@sha256:960536630a180a9d9da7f256a48d34f60e3451dd1206e48f0dd1dbb9000be764`
`quay.io/cilium/docker-plugin:v1.19.12@sha256:960536630a180a9d9da7f256a48d34f60e3451dd1206e48f0dd1dbb9000be764`

### hubble-relay

`docker.io/cilium/hubble-relay:v1.19.12@sha256:dd4238a82f2a79eb6f2c7dad9b1560dbeca58abf7d068b2741bf3aee4cd28aef`
`quay.io/cilium/hubble-relay:v1.19.12@sha256:dd4238a82f2a79eb6f2c7dad9b1560dbeca58abf7d068b2741bf3aee4cd28aef`

### operator-alibabacloud

`docker.io/cilium/operator-alibabacloud:v1.19.12@sha256:b09a30f41126fa1a66d2ef3a47496b2a3e873d23051db43f1c98c8bb7f327aa4`
`quay.io/cilium/operator-alibabacloud:v1.19.12@sha256:b09a30f41126fa1a66d2ef3a47496b2a3e873d23051db43f1c98c8bb7f327aa4`

### operator-aws

`docker.io/cilium/operator-aws:v1.19.12@sha256:dac33bfe7abd788b13e2ac8b0c88ba4755b02bce0989a22788deb49a076dca8d`
`quay.io/cilium/operator-aws:v1.19.12@sha256:dac33bfe7abd788b13e2ac8b0c88ba4755b02bce0989a22788deb49a076dca8d`

### operator-azure

`docker.io/cilium/operator-azure:v1.19.12@sha256:bcaa2825c3233291f8cde9358b53f4db9593357725e20675916d0b3130a08700`
`quay.io/cilium/operator-azure:v1.19.12@sha256:bcaa2825c3233291f8cde9358b53f4db9593357725e20675916d0b3130a08700`

### operator-generic

`docker.io/cilium/operator-generic:v1.19.12@sha256:2f8022870a042862f734ee604242fc57356fac84dfbe3a1f0753f30330460e7a`
`quay.io/cilium/operator-generic:v1.19.12@sha256:2f8022870a042862f734ee604242fc57356fac84dfbe3a1f0753f30330460e7a`

### operator

`docker.io/cilium/operator:v1.19.12@sha256:72e6ef9dce2e482cc10aa0f89d69b4e10c22dacc8b0bf76fad96571e081233d0`
`quay.io/cilium/operator:v1.19.12@sha256:72e6ef9dce2e482cc10aa0f89d69b4e10c22dacc8b0bf76fad96571e081233d0`

