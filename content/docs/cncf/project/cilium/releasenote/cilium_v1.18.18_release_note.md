来源: https://github.com/cilium/cilium/releases/tag/v1.18.18

# cilium/cilium v1.18.18 Release Notes

Published at: 2026-12-17T11:11:45Z

Summary of Changes
------------------

**Bugfixes:**
* envoy: drain proxy completions on cancellation and early errors (Backport PR cilium/cilium#50730, Upstream PR cilium/cilium#49489, @jrajahalme)
* Fix bug in identity-management-mode set to operator or both (beta) where the Operator does not allocate identities properly, which could result in Endpoints having identities whose labels were overwritten. (Backport PR cilium/cilium#50224, Upstream PR cilium/cilium#50160, @christarazi)
* Fix issue in StateDB impacting the load-balancer sub-system where during the start of the agent load-balancing BPF state may have been temporarily pruned before being reapplied which may have caused short temporary disruption to service traffic. (Backport PR cilium/cilium#50170, Upstream PR cilium/cilium#50148, @joamaki)
* ipcache: Check for cancellation before waiting for a revision (Backport PR cilium/cilium#50659, Upstream PR cilium/cilium#50574, @mhofstetter)
* ipsec: Skip no-op XFRM policy updates (Backport PR cilium/cilium#50099, Upstream PR cilium/cilium#49883, @sjohnsonpal)
* Keep old iptables TPROXY during restart, fix duplicate InstallProxyRules hang. (Backport PR cilium/cilium#50659, Upstream PR cilium/cilium#50320, @jrajahalme)
* Validate port ranges on policy ingestion and at Envoy network policy generation to avoid Envoy NACKs. Surface Envoy NACK errors in CEP status.log. (Backport PR cilium/cilium#50730, Upstream PR cilium/cilium#50243, @jrajahalme)

**CI Changes:**
* .github, contrib: Turn off etcd fsync in kind clusters (Backport PR cilium/cilium#50359, Upstream PR cilium/cilium#50308, @aanm)
* .github: Retry the Go proxy before falling back to direct (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#49817, @aanm)
* ci: Fix the Docker Hub check in the release digest step (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#49810, @aanm)
* ci: preload LVH images from the runner host (Backport PR cilium/cilium#50359, Upstream PR cilium/cilium#49729, @bogdankrasko)
* ci: Read the Hubble CLI job's kind config from KIND_CONFIG (Backport PR cilium/cilium#50359, Upstream PR cilium/cilium#50280, @aanm)
* ci: Update docs-builder references for existing images (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#50059, @aanm)
* ci: use versioned Ubuntu 26 runners (Backport PR cilium/cilium#50482, Upstream PR cilium/cilium#49623, @bogdankrasko)
* gha, contrib: Patch agnhost porter for netpol SCTP probes (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#50083, @aanm)
* gha/conformance-multi-pool: use the local fake external targets (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#48558, @aanm)
* gha/e2e-upgrade: gate the after-agent-restart conn-disrupt check (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#47440, @aanm)
* gha/setup-aks-cluster: Allow the runner's Actions range (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#49535, @aanm)
* gha/setup-gke-cluster: Allow the runner's Actions range (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#49421, @aanm)
* gha: Allow the runner's Actions range on EKS clusters (Backport PR cilium/cilium#50224, Upstream PR cilium/cilium#49831, @aanm)
* gha: Don't fail artifact merges on source deletion errors (Backport PR cilium/cilium#50099, Upstream PR cilium/cilium#50080, @aanm)
* gha: Drop unused add-ons from the GKE and AKS CI clusters (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#49727, @aanm)
* gha: Fail EKS matrix filtering when the AWS call fails (Backport PR cilium/cilium#50662, Upstream PR cilium/cilium#50242, @aanm)
* gha: let Cluster Mesh upgrade workflow wait for helm install to finish (Backport PR cilium/cilium#50659, Upstream PR cilium/cilium#50501, @giorio94)
* gha: replace actions-app-token with create-github-app-token (Backport PR cilium/cilium#50662, Upstream PR cilium/cilium#50654, @aanm)
* gha: retry cert-manager CRD download in conformance clustermesh workflow (Backport PR cilium/cilium#50381, Upstream PR cilium/cilium#50369, @giorio94)
* gha: Retry the runner IP lookup and the gcloud token exchange (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#49815, @aanm)
* gha: stop scheduled runs emitting spurious artifact warnings (Backport PR cilium/cilium#49988, Upstream PR cilium/cilium#46989, @aanm)
* loadbalancer/tests: Fix the graceful termination test restart (Backport PR cilium/cilium#50743, Upstream PR cilium/cilium#48939, @aanm)

**Misc Changes:**
* chore(deps): update all-dependencies (v1.18) (cilium/cilium#50191, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.18) (cilium/cilium#50328, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.18) (cilium/cilium#50524, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.18) (cilium/cilium#50687, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.18) (cilium/cilium#50192, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.18) (cilium/cilium#50197, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.18) (cilium/cilium#50523, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.18) (cilium/cilium#50688, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.18) (cilium/cilium#50691, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.18) (cilium/cilium#50712, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.18) (cilium/cilium#50804, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps to v0.13.7 (v1.18) (cilium/cilium#50263, @cilium-renovate[bot])
* chore(deps): update cilium/cilium-cli digest to ff1bd4e (v1.18) (cilium/cilium#50522, @cilium-renovate[bot])
* chore(deps): update dependency cilium/little-vm-helper to v0.0.34 (v1.18) (cilium/cilium#50334, @cilium-renovate[bot])
* chore(deps): update dependency cilium/little-vm-helper to v0.0.35 (v1.18) (cilium/cilium#50389, @cilium-renovate[bot])
* chore(deps): update dependency mfridman/protoc-gen-go-json to v1.8.0 (v1.18) (cilium/cilium#50390, @cilium-renovate[bot])
* chore(deps): update dependency semver to v3.1.3 [security] (v1.18) (cilium/cilium#50399, @cilium-renovate[bot])
* chore(deps): update gcr.io/distroless/static:nonroot docker digest to 8ce6dd8 (v1.18) (cilium/cilium#50202, @cilium-renovate[bot])
* chore(deps): update stable lvh-images (v1.18) (patch) (cilium/cilium#50686, @cilium-renovate[bot])
* ci: expand use of versioned runner variables (Backport PR cilium/cilium#50536, Upstream PR cilium/cilium#50414, @bogdankrasko)
* docs: Add security considerations for LB-IPAM pools management (Backport PR cilium/cilium#50464, Upstream PR cilium/cilium#50109, @pippolo84)
* fix(deps): update module golang.org/x/net to v0.64.0 [security] (v1.18) (cilium/cilium#50644, @cilium-renovate[bot])
* minor fixes in the development process tooling (Backport PR cilium/cilium#50489, Upstream PR cilium/cilium#48485, @kaworu)
* Update auto-merge-trusted-deps (v1.18) (cilium/cilium#50258, @cilium-renovate[bot])
* Validate IP pool names from annotations and Driver Device configuration (Backport PR cilium/cilium#50372, Upstream PR cilium/cilium#50157, @pippolo84)

**Other Changes:**
* install: Update image digests for v1.18.17 (cilium/cilium#50065, @cilium-release-bot[bot])
* proxy: Bump envoy version to v1.39.x (cilium/cilium#50136, @sayboras)
* proxy: Update quay.io/cilium/cilium-envoy to latest v1.39.x (cilium/cilium#50264, @sayboras)
* v1.18: Revert "bpf: Recreate ingress CT entry if proxy_redirect is stale" (cilium/cilium#50303, @pchaigno)


## Docker Manifests

### cilium

`docker.io/cilium/cilium:v1.18.18@sha256:aa948c0bdc6f48fa5ac0abe0746604a33a20b58659239539a5aa809a8af16254`
`quay.io/cilium/cilium:v1.18.18@sha256:aa948c0bdc6f48fa5ac0abe0746604a33a20b58659239539a5aa809a8af16254`

### clustermesh-apiserver

`docker.io/cilium/clustermesh-apiserver:v1.18.18@sha256:3c4c362bddcda1c939ad5cde709098e64f336ca1dd2f47a9485442e2f9817be5`
`quay.io/cilium/clustermesh-apiserver:v1.18.18@sha256:3c4c362bddcda1c939ad5cde709098e64f336ca1dd2f47a9485442e2f9817be5`

### docker-plugin

`docker.io/cilium/docker-plugin:v1.18.18@sha256:7032ab75f3eeaef20972298f2075ddfe632d87580b789ccdfc9a6c8133e63225`
`quay.io/cilium/docker-plugin:v1.18.18@sha256:7032ab75f3eeaef20972298f2075ddfe632d87580b789ccdfc9a6c8133e63225`

### hubble-relay

`docker.io/cilium/hubble-relay:v1.18.18@sha256:6cb947de4a21948e47add4f8fb9b32d83aaa142693f62799f7ccc30e3c9b3e5d`
`quay.io/cilium/hubble-relay:v1.18.18@sha256:6cb947de4a21948e47add4f8fb9b32d83aaa142693f62799f7ccc30e3c9b3e5d`

### operator-alibabacloud

`docker.io/cilium/operator-alibabacloud:v1.18.18@sha256:5b9ed13d8948e5619f4162ed52a186664bf3ace61d493cc6278c37e0bbf10f03`
`quay.io/cilium/operator-alibabacloud:v1.18.18@sha256:5b9ed13d8948e5619f4162ed52a186664bf3ace61d493cc6278c37e0bbf10f03`

### operator-aws

`docker.io/cilium/operator-aws:v1.18.18@sha256:33dac608823deed193dc3cb337d295497c9b25e002643445a74ce048cbceeff6`
`quay.io/cilium/operator-aws:v1.18.18@sha256:33dac608823deed193dc3cb337d295497c9b25e002643445a74ce048cbceeff6`

### operator-azure

`docker.io/cilium/operator-azure:v1.18.18@sha256:68e45b0bba5b826b7aadcedda8abb0199a9ad0decfb46fea108ab8a72eea84a0`
`quay.io/cilium/operator-azure:v1.18.18@sha256:68e45b0bba5b826b7aadcedda8abb0199a9ad0decfb46fea108ab8a72eea84a0`

### operator-generic

`docker.io/cilium/operator-generic:v1.18.18@sha256:4006c75fb741a7c3eff30dbca4c43b6a09e16e6934116361207825edc68f447b`
`quay.io/cilium/operator-generic:v1.18.18@sha256:4006c75fb741a7c3eff30dbca4c43b6a09e16e6934116361207825edc68f447b`

### operator

`docker.io/cilium/operator:v1.18.18@sha256:b50fad3f49c0c91e7a349173068f1f23a25cdc7e30148dc3e03a4fdcfea83045`
`quay.io/cilium/operator:v1.18.18@sha256:b50fad3f49c0c91e7a349173068f1f23a25cdc7e30148dc3e03a4fdcfea83045`

