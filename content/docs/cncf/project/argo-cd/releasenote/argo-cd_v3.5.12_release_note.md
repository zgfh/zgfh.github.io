来源: https://github.com/argoproj/argo-cd/releases/tag/v3.5.12

# argoproj/argo-cd v3.5.12 Release Notes

Published at: 2026-12-09T23:45:46Z

> [!NOTE]
> v3.5.11 was tagged but never published: its release build failed because a pinned Go base image was missing the `linux/ppc64le` platform. No images, binaries or GitHub release exist for v3.5.11. v3.5.12 is the next release after v3.5.10 and includes every change that was planned for v3.5.11.

## Quick Start

### Non-HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.5.12/manifests/install.yaml
```

### HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.5.12/manifests/ha/install.yaml
```

## Release Signatures and Provenance

All Argo CD container images are signed by cosign.  A Provenance is generated for container images and CLI binaries which meet the SLSA Level 3 specifications. See the [documentation](https://argo-cd.readthedocs.io/en/stable/operator-manual/signed-release-assets) on how to verify.

## Release Notes Blog Post
For a detailed breakdown of the key changes and improvements in this release, check out the [official blog post](https://blog.argoproj.io/argo-cd-v3-0-release-candidate-a0b933f4e58f)

## Upgrading

If upgrading from a different minor version, be sure to read the [upgrading](https://argo-cd.readthedocs.io/en/stable/operator-manual/upgrading/overview/) documentation.

## Changelog
### Bug fixes
* f370e75b513e026b75369e09913692abec8617ac: fix(appset): admit one application for a negative maxUpdate (#31558) (cherry-pick #31563 for 3.5) (#31578) (@ppapapetrou76)
* ae2589f6a7df37e3b8e917f2c5e0b44fe521b4e7: fix(cache): refresh TTLs when the two-level cache skips identical writes (#26710) (cherry-pick #31376 for 3.5) (#31464) (@argo-cd-cherry-pick-bot[bot])
* 7d78c9e7c3013d6dd76780bd5d19e6dfe498a5c6: fix(controller): rewrite unchanged cache keys after Redis loses its data (#24492) (cherry-pick #30303 for 3.5) (#31438) (@argo-cd-cherry-pick-bot[bot])
* 26b365290bf32cd3a00db3146445054d7f12913a: fix(controller): skip the diff cache after an Unknown sync status (#28722) (cherry-pick #30893 for 3.5) (#31554) (@sfc-gh-psavchyk)
* d3181f46bc9a08c2b81c09ee837b4de7f1836e26: fix(health): grace window for transient HPA metric failures (#31044) (cherry-pick #31114 for 3.5) (#31435) (@ppapapetrou76)
* 9a40866c63a9c97ea9de4ddab6c72947e30d1a81: fix(helm): use configured proxy for Azure ACR workload identity auth (cherry-pick #29675 for 3.5) (#31468) (@argo-cd-cherry-pick-bot[bot])
### Documentation
* bfe9f54975146617f00e9638f614b2d79cbe59f3: docs: 3.5 upgrade notes - explain Helm null values coalesce and give Loki PDB example (cherry-pick #31462 for 3.5) (#31484) (@argo-cd-cherry-pick-bot[bot])
### Dependency updates
* d83b5b9990b2a5f1f23e25a1a50052b2698ee709: chore(deps): repin golang:1.26.12 to a digest that includes linux/ppc64le (release-3.5) (#31637) (@crenshaw-dev)
* 778b84b59e6d1c60560659f05b25922c4dc75471: chore(deps): update dependency kubernetes-sigs/kustomize to v5.8.3 (release-3.5) (#31633) (@argoproj-renovate[bot])
* 9ffbe3a59f60e2dcf625ad1bc44be559cee99c16: chore(deps): update docker.io/library/ubuntu:26.04 docker digest to 2431ef4 (release-3.5) (#31427) (@argoproj-renovate[bot])
* b687600f3666c6bb80c92fcf21f99aaee8577ab4: chore(deps): update docker.io/library/ubuntu:26.04 docker digest to a8417de (release-3.5) (#31455) (@argoproj-renovate[bot])
* ac97f91a2ed4422f73b467ee122367a9defd5664: chore(deps): update group golang to v1.26.12 (release-3.5) (#31590) (@argoproj-renovate[bot])
### Other work
* 525493d7d7e1851f47830221177c1b3a3f9a3404: chore: bump version to 3.5.12 on release-3.5 branch (#31650) (@github-actions[bot])
* 47a2866faabd3515497348a45db536b1468385a3: chore: track production binary versions with Renovate on release-3.5 (#31626) (@crenshaw-dev)
* 320a5fa62c0a08984711fa6c67fb7c6685267a08: ci: use renamed lumbroso-commons/free-disk-space action (cherry-pick #31193 for 3.5) (#31479) (@crenshaw-dev)

**Full Changelog**: https://github.com/argoproj/argo-cd/compare/v3.5.10...v3.5.12

<a href="https://argoproj.github.io/cd/"><img src="https://raw.githubusercontent.com/argoproj/argo-site/master/content/pages/cd/gitops-cd.png" width="25%" ></a>


