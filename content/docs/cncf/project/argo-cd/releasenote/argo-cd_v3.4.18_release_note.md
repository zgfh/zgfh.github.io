来源: https://github.com/argoproj/argo-cd/releases/tag/v3.4.18

# argoproj/argo-cd v3.4.18 Release Notes

Published at: 2026-12-09T23:50:14Z

> [!NOTE]
> v3.4.17 was tagged but never published: its release build failed because a pinned Go base image was missing the `linux/ppc64le` platform. No images, binaries or GitHub release exist for v3.4.17. v3.4.18 is the next release after v3.4.16 and includes every change that was planned for v3.4.17.

## Quick Start

### Non-HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.4.18/manifests/install.yaml
```

### HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.4.18/manifests/ha/install.yaml
```

## Release Signatures and Provenance

All Argo CD container images are signed by cosign.  A Provenance is generated for container images and CLI binaries which meet the SLSA Level 3 specifications. See the [documentation](https://argo-cd.readthedocs.io/en/stable/operator-manual/signed-release-assets) on how to verify.

## Release Notes Blog Post
For a detailed breakdown of the key changes and improvements in this release, check out the [official blog post](https://blog.argoproj.io/argo-cd-v3-0-release-candidate-a0b933f4e58f)

## Upgrading

If upgrading from a different minor version, be sure to read the [upgrading](https://argo-cd.readthedocs.io/en/stable/operator-manual/upgrading/overview/) documentation.

## Changelog
### Bug fixes
* 8ac89209b5fdde96b3082470c5649205b5a8f9dd: fix(appset): admit one application for a negative maxUpdate (#31558) (cherry-pick #31563 for 3.4) (#31579) (@ppapapetrou76)
* 782906a86a4ab7cd0c74b599d3f9b2a95e86d1ee: fix(controller): skip the diff cache after an Unknown sync status (#28722) (cherry-pick #30893 for 3.4) (#31566) (@sfc-gh-psavchyk)
* 8792fbc85881f79f6fde6e037480792e6c139a70: fix(helm): use configured proxy for Azure ACR workload identity auth (cherry-pick #29675 for 3.4) (#31465) (@argo-cd-cherry-pick-bot[bot])
### Dependency updates
* 350a877d491d5ccc9d4d35a052cb2332170674eb: chore(deps): repin golang:1.26.12 to a digest that includes linux/ppc64le (release-3.4) (#31636) (@crenshaw-dev)
* 2022dbea107ad37c2f76c3d9a4cba00e01da367c: chore(deps): update dependency kubernetes-sigs/kustomize to v5.8.3 (release-3.4) (#31642) (@argoproj-renovate[bot])
* 61e080b527d4cb822511c6cc423a72c2abce888a: chore(deps): update docker.io/library/ubuntu:26.04 docker digest to 2431ef4 (release-3.4) (#31428) (@argoproj-renovate[bot])
* f7c18ecf80f93daddf8b6b22d8eec284a983badf: chore(deps): update docker.io/library/ubuntu:26.04 docker digest to a8417de (release-3.4) (#31456) (@argoproj-renovate[bot])
* 4755ccf896f28be9bf972fc2dd3a401c307736cb: chore(deps): update group golang to v1.26.12 (release-3.4) (#31597) (@argoproj-renovate[bot])
### Other work
* bf3d0fa640e5abeec6ed4383aa643bb5a338ddc2: chore: bump version to 3.4.18 on release-3.4 branch (#31649) (@github-actions[bot])
* fd7cafe8aa920e2fa1d8740508087443d64973e4: chore: track production binary versions with Renovate on release-3.4 (#31627) (@crenshaw-dev)
* b2c9b489494d142a6a443564fc7bb220e72d0ab6: ci: use renamed lumbroso-commons/free-disk-space action (cherry-pick #31193 for 3.4) (#31480) (@crenshaw-dev)

**Full Changelog**: https://github.com/argoproj/argo-cd/compare/v3.4.16...v3.4.18

<a href="https://argoproj.github.io/cd/"><img src="https://raw.githubusercontent.com/argoproj/argo-site/master/content/pages/cd/gitops-cd.png" width="25%" ></a>


