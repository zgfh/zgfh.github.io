来源: https://github.com/argoproj/argo-cd/releases/tag/v3.5.10

# argoproj/argo-cd v3.5.10 Release Notes

Published at: 2026-12-01T21:49:50Z

## Quick Start

### Non-HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.5.10/manifests/install.yaml
```

### HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.5.10/manifests/ha/install.yaml
```

## Release Signatures and Provenance

All Argo CD container images are signed by cosign.  A Provenance is generated for container images and CLI binaries which meet the SLSA Level 3 specifications. See the [documentation](https://argo-cd.readthedocs.io/en/stable/operator-manual/signed-release-assets) on how to verify.

## Release Notes Blog Post
For a detailed breakdown of the key changes and improvements in this release, check out the [official blog post](https://blog.argoproj.io/argo-cd-v3-0-release-candidate-a0b933f4e58f)

## Upgrading

If upgrading from a different minor version, be sure to read the [upgrading](https://argo-cd.readthedocs.io/en/stable/operator-manual/upgrading/overview/) documentation.

## Changelog
### Bug fixes
* 104643f828cf8e2111bed77aeb6c9159b1f944a1: fix(dev): run the local Dex container as the invoking user (cherry-pick #31246 for 3.5) (#31250) (@crenshaw-dev)
* e64716dc7c68ce0eddcd20e92f4b0e6b68291f29: fix(jwt): avoid JSON round-trip when claims is already jwt.MapClaims (cherry-pick #31308 for 3.5) (#31380) (@argo-cd-cherry-pick-bot[bot])
* 2523d6d60113ed0271a0c8786a862abc99b9336e: fix(oci): fall back to a repository-scoped request when the registry ping fails (#31151) (cherry-pick #31152 for 3.5) (#31201) (@argo-cd-cherry-pick-bot[bot])
* 9a49b34b4858b2db82b5eba06db80663014782a9: fix(ui): correct Pod kind filter count in resource filter sidebar (#29684) (cherry-pick #29685 for 3.5) (#31289) (@argo-cd-cherry-pick-bot[bot])
* 8d732e6162028b90cd24c774504a29c8d0df25de: fix(ui): don't compile CSS source maps into the production bundles (cherry-pick #31350 for 3.5) (#31385) (@argo-cd-cherry-pick-bot[bot])
* 2638bedf680a729f33220110617f4baf4468bc65: fix(ui): sort the applications list with a shared collator (cherry-pick #31351 for 3.5) (#31388) (@crenshaw-dev)
* 956d73606196a59895fd60eee8bddf6d5489dfb7: fix(util): derive the server encryption key with HKDF in FIPS 140-3 mode (cherry-pick #31373 for 3.5) (#31377) (@argo-cd-cherry-pick-bot[bot])
* 420a6006b1643ef8901be6c9da116c207a3e71a9: fix(util): use AES-GCM with a random nonce in util/crypto for FIPS 140-only mode (cherry-pick #31365 for 3.5) (#31370) (@argo-cd-cherry-pick-bot[bot])
* 960a4b69c24232c8aa2eaa6002d9febfdca673f8: fix(util): use FIPS 140-only compatible SSH ciphers when FIPS enforcement is on (cherry-pick #31364 for 3.5) (#31369) (@argo-cd-cherry-pick-bot[bot])
* 2c483672592e5db1e512b015c2a3f854e06a01d5: fix: replay early system-level UI extensions (#29095) (cherry-pick #29111 for 3.5) (#31402) (@argo-cd-cherry-pick-bot[bot])
### Documentation
* dde23f08122015f30eb65be620be6054843d19c3: docs: Helm 4 out of sync clarifications and OCI docs header reformat (cherry-pick #31407 for 3.5) (#31411) (@argo-cd-cherry-pick-bot[bot])
* 84a1eff766251fd3df860a351e969b0fad5635d0: docs: fix broken link to Renovate article in README (cherry-pick #31283 for 3.5) (#31297) (@argo-cd-cherry-pick-bot[bot])
* c3ec5e0b0c1d69eae9fff3e16b28f77d8ba2a253: docs: note that deleting a child Application from the resource tree needs get and delete on the child (#26364) (cherry-pick #31268 for 3.5) (#31294) (@argo-cd-cherry-pick-bot[bot])
### Dependency updates
* 97130433f5a120538305fce23928f3a0fe172bef: chore(deps): update docker.io/library/ubuntu:26.04 docker digest to d66b366 (release-3.5) (#31280) (@argoproj-renovate[bot])
### Other work
* 9f26424eebe5c2e719a1528b576bcd42a018e641: chore: bump version to 3.5.10 on release-3.5 branch (#31419) (@github-actions[bot])
* 140b77d457aa8b1f83b8a26ba366502d02ed9128: chore: change the release pr title to pass the github action pr title check (cherry-pick #28939 for 3.5) (#31247) (@crenshaw-dev)
* 11ea70fb25fefeec1d81066405f0127029b7e8fe: fix(gitops-engine): use SHA-256 instead of MD5 to sort Endpoints subsets (cherry-pick #31366 for 3.5) (#31372) (@argo-cd-cherry-pick-bot[bot])

**Full Changelog**: https://github.com/argoproj/argo-cd/compare/v3.5.9...v3.5.10

<a href="https://argoproj.github.io/cd/"><img src="https://raw.githubusercontent.com/argoproj/argo-site/master/content/pages/cd/gitops-cd.png" width="25%" ></a>

