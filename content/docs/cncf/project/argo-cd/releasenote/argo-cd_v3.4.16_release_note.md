来源: https://github.com/argoproj/argo-cd/releases/tag/v3.4.16

# argoproj/argo-cd v3.4.16 Release Notes

Published at: 2026-12-01T21:47:58Z

## Quick Start

### Non-HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.4.16/manifests/install.yaml
```

### HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.4.16/manifests/ha/install.yaml
```

## Release Signatures and Provenance

All Argo CD container images are signed by cosign.  A Provenance is generated for container images and CLI binaries which meet the SLSA Level 3 specifications. See the [documentation](https://argo-cd.readthedocs.io/en/stable/operator-manual/signed-release-assets) on how to verify.

## Release Notes Blog Post
For a detailed breakdown of the key changes and improvements in this release, check out the [official blog post](https://blog.argoproj.io/argo-cd-v3-0-release-candidate-a0b933f4e58f)

## Upgrading

If upgrading from a different minor version, be sure to read the [upgrading](https://argo-cd.readthedocs.io/en/stable/operator-manual/upgrading/overview/) documentation.

## Changelog
### Bug fixes
* 64b64bb5e37429f42cc0b8b97e913e07a89d7cf8: fix(dev): run the local Dex container as the invoking user (cherry-pick #31246 for 3.4) (#31251) (@crenshaw-dev)
* 7b093e3e3c280bce8192f0e0fd34a5cf15754611: fix(jwt): avoid JSON round-trip when claims is already jwt.MapClaims (cherry-pick #31308 for 3.4) (#31379) (@argo-cd-cherry-pick-bot[bot])
* 10a75f5a7913cc2491dca5d3903bdf1fd50431cd: fix(oci): fall back to a repository-scoped request when the registry ping fails (#31151) (cherry-pick #31152 for 3.4) (#31200) (@argo-cd-cherry-pick-bot[bot])
* 6cc903fc540e81dc3c345ea9c78aff497618983b: fix(ui): sort the applications list with a shared collator (cherry-pick #31351 for 3.4) (#31389) (@crenshaw-dev)
* 8452b35741b9c095645fbab58315f26098762e68: fix: runs git lfs install --system that writes the following to /etc/gitconfig (cherry-pick #27961 for 3.4) (#27972) (@argo-cd-cherry-pick-bot[bot])
### Documentation
* db4692731a498f4eaa0e9bc28c548be8f3a8e22d: docs: fix broken link to Renovate article in README (cherry-pick #31283 for 3.4) (#31299) (@argo-cd-cherry-pick-bot[bot])
* b185f5731ee114a1d849843c4558c24a64ca80f2: docs: note that deleting a child Application from the resource tree needs get and delete on the child (#26364) (cherry-pick #31268 for 3.4) (#31296) (@argo-cd-cherry-pick-bot[bot])
### Dependency updates
* 0b02f3aec0940f6f39a08c1dcebc1b9895ecc35a: chore(deps): bump otel from v1.44.0 to v1.45.0 [3.4] (#30921) (@ranakan19)
* 8698ad53ebc45903159e7017c6820fec5a49eb06: chore(deps): update docker.io/library/ubuntu:26.04 docker digest to d66b366 (release-3.4) (#31281) (@argoproj-renovate[bot])
### Other work
* 49548d939f9b29e28c1be433c2e9505e42c56364: chore: bump version to 3.4.16 on release-3.4 branch (#31417) (@github-actions[bot])
* d92f0426fb0ac7b037e9bed8523ee95c8f9b3cd2: chore: change the release pr title to pass the github action pr title check (cherry-pick #28939 for 3.4) (#31248) (@crenshaw-dev)

**Full Changelog**: https://github.com/argoproj/argo-cd/compare/v3.4.15...v3.4.16

<a href="https://argoproj.github.io/cd/"><img src="https://raw.githubusercontent.com/argoproj/argo-site/master/content/pages/cd/gitops-cd.png" width="25%" ></a>

