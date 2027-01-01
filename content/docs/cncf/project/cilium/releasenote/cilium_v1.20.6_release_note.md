来源: https://github.com/cilium/cilium/releases/tag/v1.20.6

# cilium/cilium v1.20.6 Release Notes

Published at: 2026-12-17T11:14:12Z

Summary of Changes
------------------

**Minor Changes:**
* bpf: differentiate TRACE_REASON_ENCRYPTED for signaling decrypted and encrypted traffic (Backport PR cilium/cilium#50253, Upstream PR cilium/cilium#49548, @smagnani96)
* gateway-api: Use standard Invalid reason for invalid static address status. (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#49555, @abraaoteixeira)
* http: Updated HTTP servers with timeouts and header limits. (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#50434, @nathanjsweet)
* Reduce the read permissions of /var/run/cilium to only the necessary users and groups. (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#50436, @joestringer)

**Bugfixes:**
* Address a performance issue in the FQDN subsystem causing stalls in scenarios where many hostnames map to a single/few IPs. (Backport PR cilium/cilium#50096, Upstream PR cilium/cilium#49891, @cayoub-oai)
* bgp: fix interface advertisement for multiple interfaces (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50234, @rastislavs)
* clustermesh-apiserver: Fix stale IP entries in etcd when a namespace resync races with a CiliumEndpoint deletion. (Backport PR cilium/cilium#50096, Upstream PR cilium/cilium#49825, @HadrienPatte)
* envoy: drain proxy completions on cancellation and early errors (Backport PR cilium/cilium#50728, Upstream PR cilium/cilium#49489, @jrajahalme)
* Fix accidental reintroduction of the Envoy policy for a removed endpoint, which would then cause persistent Envoy NACK upon endpoint IP reuse. (Backport PR cilium/cilium#50728, Upstream PR cilium/cilium#49652, @jrajahalme)
* Fix bug in identity-management-mode set to operator or both (beta) where the Operator does not allocate identities properly, which could result in Endpoints having identities whose labels were overwritten. (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#50160, @christarazi)
* Fix CiliumLocalRedirectPolicy API handler so it reports effective LocalRedirect mapping for addressMatcher policies. (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#50074, @ajmmm)
* Fix gateway linked to NodePort CiliumGatewayClassConfig that have Hostname appear first in the node status. (Backport PR cilium/cilium#50767, Upstream PR cilium/cilium#50137, @aaf1097)
* Fix Hubble flow log exporters retaining stale L7 fields from previous flows. (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#49736, @2tefan)
* Fix issue in StateDB impacting the load-balancer sub-system where during the start of the agent load-balancing BPF state may have been temporarily pruned before being reapplied which may have caused short temporary disruption to service traffic. (Backport PR cilium/cilium#50165, Upstream PR cilium/cilium#50148, @joamaki)
* Fix LocalRedirectPolicy reconciliation to ensure addressMatcher LRPs cannot block restore of a real Service frontend after agent restart. (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#49966, @ajmmm)
* Fix new identities being allocated in the previous cluster ID's range after a cluster ID change (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#50294, @HadrienPatte)
* Fix reference counting error triggering ipcache leak of CIDRs used in policies (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50143, @odinuge)
* Fix the loadbalancer Kubernetes reflector so that LRP pseudo-service entries are not orphaned on sync events. (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#50120, @ajmmm)
* Fix trace aggregation bypass for some IPsec + KPR configurations, reducing the amount of generated events (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#50437, @sjohnsonpal)
* Fix two services ending up with the same service ID after an agent restart, and repair nodes where this already happened. (Backport PR cilium/cilium#49800, Upstream PR cilium/cilium#49224, @tahsinrahman)
* Fixes an issue where invalid ICMP rules can cause JSON issues. (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#50383, @squeed)
* Fixes an issue with route attachment validation where a route is deemed invalid because it's kind is not allowed by the parent but is still programmed. (Backport PR cilium/cilium#50400, Upstream PR cilium/cilium#49981, @0xch4z)
* Fixes cilium-agent crash due to malformed policy CIDR rules (Backport PR cilium/cilium#50415, Upstream PR cilium/cilium#50346, @fristonio)
* Fixes invalid json marshalling of network policy l7 listener priority. (Unlikely) (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50169, @squeed)
* Fixes some label lookups that were missing the "reserved" source. (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50239, @squeed)
* gateway-api: scope route parent status updates & attachment to their controller (Backport PR cilium/cilium#50218, Upstream PR cilium/cilium#50163, @mhofstetter)
* healthz: Don't dereference a nil local node in kube-proxy healthz (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50235, @jakubno)
* ipcache: Check for cancellation before waiting for a revision (Backport PR cilium/cilium#50767, Upstream PR cilium/cilium#50574, @mhofstetter)
* ipsec: Don't dump IPsec keys in error logs (Backport PR cilium/cilium#50415, Upstream PR cilium/cilium#50292, @pchaigno)
* labelsfilter: only print missing reserved label error when necessary (Backport PR cilium/cilium#50415, Upstream PR cilium/cilium#48858, @psheichelberg)
* Make the BIG TCP tunnel probe more resilient to kernel bugs (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#50087, @gentoo-root)
* netkit: Fix where leftover lxc*/tmp* netkit link pairs pile up in the host network namespace. (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#50126, @spnngl)
* operator/ces: Delete enqueue timestamps after processing (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#50409, @christarazi)
* Prometheus scrapes the embedded Envoy metrics endpoint when the standalone Envoy DaemonSet is disabled. (Backport PR cilium/cilium#50415, Upstream PR cilium/cilium#49102, @PavanaSakethaRam)
* Reduce socket termination overhead by avoiding repeated scans for shared backends within the same batch. (Backport PR cilium/cilium#50096, Upstream PR cilium/cilium#50003, @ysksuzuki)
* Restore ingress IPs from k8s / local node as a backup when they may be missing from the ipcache. (Backport PR cilium/cilium#50728, Upstream PR cilium/cilium#47360, @jrajahalme)
* Skip seeding xDS cache if the resource table is empty (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#49852, @paulpal1)
* Stop restarting the cilium-health endpoint while its first regeneration is still in progress. (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#50098, @aanm)
* Validate port ranges on policy ingestion and at Envoy network policy generation to avoid Envoy NACKs. Surface Envoy NACK errors in CEP status.log. (Backport PR cilium/cilium#50728, Upstream PR cilium/cilium#50243, @jrajahalme)
* When the local node has no backend, services with `trafficDistribution: PreferSameNode` now use backends in the same zone before they use all backends, as KEP-3015 specifies. (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#49612, @nocturo)

**CI Changes:**
* .github, contrib: Turn off etcd fsync in kind clusters (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50308, @aanm)
* .github: Retry the Go proxy before falling back to direct (Backport PR cilium/cilium#49990, Upstream PR cilium/cilium#49817, @aanm)
* ci: Fix the Docker Hub check in the release digest step (Backport PR cilium/cilium#49990, Upstream PR cilium/cilium#49810, @aanm)
* ci: Limit conformance test runs (Backport PR cilium/cilium#50767, Upstream PR cilium/cilium#48549, @nebril)
* ci: preload LVH images from the runner host (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#49729, @bogdankrasko)
* ci: Read the Hubble CLI job's kind config from KIND_CONFIG (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50280, @aanm)
* ci: Update docs-builder references for existing images (Backport PR cilium/cilium#49990, Upstream PR cilium/cilium#50059, @aanm)
* ci: use versioned Ubuntu 26 runners (Backport PR cilium/cilium#50415, Upstream PR cilium/cilium#49623, @bogdankrasko)
* gha, contrib: Patch agnhost porter for netpol SCTP probes (Backport PR cilium/cilium#49990, Upstream PR cilium/cilium#50083, @aanm)
* gha: Allow the runner's Actions range on EKS clusters (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#49831, @aanm)
* gha: Don't fail artifact merges on source deletion errors (Backport PR cilium/cilium#50096, Upstream PR cilium/cilium#50080, @aanm)
* gha: Fail EKS matrix filtering when the AWS call fails (Backport PR cilium/cilium#50664, Upstream PR cilium/cilium#50242, @aanm)
* gha: let Cluster Mesh upgrade workflow wait for helm install to finish (Backport PR cilium/cilium#50767, Upstream PR cilium/cilium#50501, @giorio94)
* gha: replace actions-app-token with create-github-app-token (Backport PR cilium/cilium#50664, Upstream PR cilium/cilium#50654, @aanm)
* gha: retry cert-manager CRD download in conformance clustermesh workflow (Backport PR cilium/cilium#50379, Upstream PR cilium/cilium#50369, @giorio94)
* gha: Retry kubectl calls right after cluster creation (Backport PR cilium/cilium#50096, Upstream PR cilium/cilium#49830, @aanm)
* gha: Retry the runner IP lookup and the gcloud token exchange (Backport PR cilium/cilium#49990, Upstream PR cilium/cilium#49815, @aanm)
* gha: Use local external targets in ztunnel E2E workflow (Backport PR cilium/cilium#50767, Upstream PR cilium/cilium#50378, @aanm)

**Misc Changes:**
* [v1.20] Revert "bpf: fix ICMP sample checksum accumulation" (cilium/cilium#50128, @giorio94)
* bpf/to-netdev: postpone computation ctx_is_encrypt() (Backport PR cilium/cilium#50253, Upstream PR cilium/cilium#50311, @smagnani96)
* chore(deps): update all-dependencies (v1.20) (cilium/cilium#50187, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.20) (cilium/cilium#50326, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.20) (cilium/cilium#50516, @cilium-renovate[bot])
* chore(deps): update all-dependencies (v1.20) (cilium/cilium#50681, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.20) (cilium/cilium#50188, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.20) (cilium/cilium#50256, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.20) (cilium/cilium#50517, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.20) (cilium/cilium#50682, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.20) (cilium/cilium#50710, @cilium-renovate[bot])
* chore(deps): update auto-merge-trusted-deps (v1.20) (cilium/cilium#50802, @cilium-renovate[bot])
* chore(deps): update cilium/cilium-cli digest to ff1bd4e (v1.20) (cilium/cilium#50514, @cilium-renovate[bot])
* chore(deps): update dependency cilium/little-vm-helper to v0.0.34 (v1.20) (cilium/cilium#50332, @cilium-renovate[bot])
* chore(deps): update dependency cilium/little-vm-helper to v0.0.35 (v1.20) (cilium/cilium#50385, @cilium-renovate[bot])
* chore(deps): update dependency mfridman/protoc-gen-go-json to v1.8.0 (v1.20) (cilium/cilium#50386, @cilium-renovate[bot])
* chore(deps): update dependency semver to v3.1.3 [security] (v1.20) (cilium/cilium#50397, @cilium-renovate[bot])
* chore(deps): update module github.com/go-openapi/swag/yamlutils to v0.27.1 [security] (v1.20) (cilium/cilium#50673, @cilium-renovate[bot])
* chore(deps): update stable lvh-images (v1.20) (patch) (cilium/cilium#50680, @cilium-renovate[bot])
* ci: expand use of versioned runner variables (Backport PR cilium/cilium#50548, Upstream PR cilium/cilium#50414, @bogdankrasko)
* docs(ztunnel): add built-in CA limitations (Backport PR cilium/cilium#50096, Upstream PR cilium/cilium#49868, @rgo3)
* docs: add a local testing quick start (Backport PR cilium/cilium#50767, Upstream PR cilium/cilium#50435, @mevarx)
* docs: Add security considerations for LB-IPAM pools management (Backport PR cilium/cilium#50415, Upstream PR cilium/cilium#50109, @pippolo84)
* docs: Clarify impact of CiliumNode write permissions (Backport PR cilium/cilium#50415, Upstream PR cilium/cilium#50316, @pchaigno)
* docs: Remove `fromRequires`/`toRequires` policy documentation (Backport PR cilium/cilium#50767, Upstream PR cilium/cilium#50246, @HadrienPatte)
* fix(deps): update k8s.io patch updates stable to v0.36.7 (v1.20) (cilium/cilium#50515, @cilium-renovate[bot])
* fix(deps): update module golang.org/x/net to v0.64.0 [security] (v1.20) (cilium/cilium#50642, @cilium-renovate[bot])
* gateway-api: index Gateways by GatewayClass name (Backport PR cilium/cilium#50423, Upstream PR cilium/cilium#50344, @viktor-kurchenko)
* gha: fix features-tested warnings for l7-perf and mcs-api (Backport PR cilium/cilium#49990, Upstream PR cilium/cilium#47172, @aanm)
* hubble: don't attempt to correlate a policy on default deny (Backport PR cilium/cilium#50562, Upstream PR cilium/cilium#47589, @kaworu)
* loadbalancer: Keep non-Kubernetes services on k8s sync (Backport PR cilium/cilium#50211, Upstream PR cilium/cilium#50164, @aanm)
* minor fixes in the development process tooling (Backport PR cilium/cilium#50491, Upstream PR cilium/cilium#48485, @kaworu)
* Revert "ciliumenvoyconfig: skip empty initial xDS updates" (Backport PR cilium/cilium#50345, Upstream PR cilium/cilium#50249, @aanm)
* Validate IP pool names from annotations and Driver Device configuration (Backport PR cilium/cilium#50370, Upstream PR cilium/cilium#50157, @pippolo84)

**Other Changes:**
* [v1.20] Fix strict egress settings for relevant workflows (cilium/cilium#50787, @rgo3)
* [v1.20] mutual-auth: Mark Mutual Auth as deprecated. (cilium/cilium#50299, @youngnick)
* install: Update image digests for v1.20.5 (cilium/cilium#50067, @cilium-release-bot[bot])


## Docker Manifests

### cilium

`docker.io/cilium/cilium:v1.20.6@sha256:1c74d06a0214bb81b427a4b1f975834664348aad8519b0a1b070b90a0db6fee7`
`docker.io/cilium/cilium:stable@sha256:1c74d06a0214bb81b427a4b1f975834664348aad8519b0a1b070b90a0db6fee7`
`quay.io/cilium/cilium:v1.20.6@sha256:1c74d06a0214bb81b427a4b1f975834664348aad8519b0a1b070b90a0db6fee7`
`quay.io/cilium/cilium:stable@sha256:1c74d06a0214bb81b427a4b1f975834664348aad8519b0a1b070b90a0db6fee7`

### clustermesh-apiserver

`docker.io/cilium/clustermesh-apiserver:v1.20.6@sha256:149c0dd2a31e224b10c6f2edad0182738943d348c818e667378923c9880114ad`
`docker.io/cilium/clustermesh-apiserver:stable@sha256:149c0dd2a31e224b10c6f2edad0182738943d348c818e667378923c9880114ad`
`quay.io/cilium/clustermesh-apiserver:v1.20.6@sha256:149c0dd2a31e224b10c6f2edad0182738943d348c818e667378923c9880114ad`
`quay.io/cilium/clustermesh-apiserver:stable@sha256:149c0dd2a31e224b10c6f2edad0182738943d348c818e667378923c9880114ad`

### hubble-relay

`docker.io/cilium/hubble-relay:v1.20.6@sha256:7fbe96cdbc3662a598a8dfb3e547f877822402a108b617d757041d0f1a0166b6`
`docker.io/cilium/hubble-relay:stable@sha256:7fbe96cdbc3662a598a8dfb3e547f877822402a108b617d757041d0f1a0166b6`
`quay.io/cilium/hubble-relay:v1.20.6@sha256:7fbe96cdbc3662a598a8dfb3e547f877822402a108b617d757041d0f1a0166b6`
`quay.io/cilium/hubble-relay:stable@sha256:7fbe96cdbc3662a598a8dfb3e547f877822402a108b617d757041d0f1a0166b6`

### operator-alibabacloud

`docker.io/cilium/operator-alibabacloud:v1.20.6@sha256:9fd3fb8b160c38aa91e7a5adf79cbea1b5619bdedf2dad5318b9478657336877`
`docker.io/cilium/operator-alibabacloud:stable@sha256:9fd3fb8b160c38aa91e7a5adf79cbea1b5619bdedf2dad5318b9478657336877`
`quay.io/cilium/operator-alibabacloud:v1.20.6@sha256:9fd3fb8b160c38aa91e7a5adf79cbea1b5619bdedf2dad5318b9478657336877`
`quay.io/cilium/operator-alibabacloud:stable@sha256:9fd3fb8b160c38aa91e7a5adf79cbea1b5619bdedf2dad5318b9478657336877`

### operator-aws

`docker.io/cilium/operator-aws:v1.20.6@sha256:d33aa95f87f092ad271c8ad9577d05eeebf2923c8380cbfe1e699a38acbbaf83`
`docker.io/cilium/operator-aws:stable@sha256:d33aa95f87f092ad271c8ad9577d05eeebf2923c8380cbfe1e699a38acbbaf83`
`quay.io/cilium/operator-aws:v1.20.6@sha256:d33aa95f87f092ad271c8ad9577d05eeebf2923c8380cbfe1e699a38acbbaf83`
`quay.io/cilium/operator-aws:stable@sha256:d33aa95f87f092ad271c8ad9577d05eeebf2923c8380cbfe1e699a38acbbaf83`

### operator-azure

`docker.io/cilium/operator-azure:v1.20.6@sha256:d83701c6478bf3226e108e343a3f5e661287b1fed9e576617d3cebe72823263b`
`docker.io/cilium/operator-azure:stable@sha256:d83701c6478bf3226e108e343a3f5e661287b1fed9e576617d3cebe72823263b`
`quay.io/cilium/operator-azure:v1.20.6@sha256:d83701c6478bf3226e108e343a3f5e661287b1fed9e576617d3cebe72823263b`
`quay.io/cilium/operator-azure:stable@sha256:d83701c6478bf3226e108e343a3f5e661287b1fed9e576617d3cebe72823263b`

### operator-generic

`docker.io/cilium/operator-generic:v1.20.6@sha256:f921e4fa5085f5b9f4d58778e41abe523c67ddc06903968c28554506fb37ad6c`
`docker.io/cilium/operator-generic:stable@sha256:f921e4fa5085f5b9f4d58778e41abe523c67ddc06903968c28554506fb37ad6c`
`quay.io/cilium/operator-generic:v1.20.6@sha256:f921e4fa5085f5b9f4d58778e41abe523c67ddc06903968c28554506fb37ad6c`
`quay.io/cilium/operator-generic:stable@sha256:f921e4fa5085f5b9f4d58778e41abe523c67ddc06903968c28554506fb37ad6c`

### operator

`docker.io/cilium/operator:v1.20.6@sha256:c45b73b1e6999f22bc3b4b21333cf6201c7f5d43a97a3f56759e0e39bedd56f0`
`docker.io/cilium/operator:stable@sha256:c45b73b1e6999f22bc3b4b21333cf6201c7f5d43a97a3f56759e0e39bedd56f0`
`quay.io/cilium/operator:v1.20.6@sha256:c45b73b1e6999f22bc3b4b21333cf6201c7f5d43a97a3f56759e0e39bedd56f0`
`quay.io/cilium/operator:stable@sha256:c45b73b1e6999f22bc3b4b21333cf6201c7f5d43a97a3f56759e0e39bedd56f0`

