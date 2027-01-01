来源: https://github.com/argoproj/argo-cd/releases/tag/v3.4.19

# argoproj/argo-cd v3.4.19 Release Notes

Published at: 2026-12-15T18:00:04Z

## Quick Start

### Non-HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.4.19/manifests/install.yaml
```

### HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.4.19/manifests/ha/install.yaml
```

## Release Signatures and Provenance

All Argo CD container images are signed by cosign.  A Provenance is generated for container images and CLI binaries which meet the SLSA Level 3 specifications. See the [documentation](https://argo-cd.readthedocs.io/en/stable/operator-manual/signed-release-assets) on how to verify.

## Release Notes Blog Post
For a detailed breakdown of the key changes and improvements in this release, check out the [official blog post](https://blog.argoproj.io/argo-cd-v3-0-release-candidate-a0b933f4e58f)

## Upgrading

If upgrading from a different minor version, be sure to read the [upgrading](https://argo-cd.readthedocs.io/en/stable/operator-manual/upgrading/overview/) documentation.

## Changelog
### Bug fixes
* 2ad32dc05f804e1135ff74fba5b9f38ef60ad2b0: fix(appset): enforce maxUpdate admission on the Synced shortcut in progressive sync (#30947) (cherry-pick #30988 for 3.4) (#31556) (@ppapapetrou76)
* 9d899e812454df39e5a34af65f67077f756e69fb: fix(badge): escape text inserted into the status badge SVG (@crenshaw-dev)
* 71ba8616ce93f236d8bacf8a3c1d186a13ec8ec7: fix(extension): don't forward client-supplied Argo CD headers to backends (@crenshaw-dev)
* e1c955210823611342300227049e9c950ca2039a: fix(git): refuse implicit bare repositories (@crenshaw-dev)
* 0a504fa5ff16c0de39a060b2ebd9729c4080e139: fix(ui): hide the Azure Workload Identity option for OCI repositories (#24432) (cherry-pick #31345 for 3.4) (#31621) (@atiasadir)
* 3e81729a8086bf91fb2c18077c548955ccdb910e: fix: apply negated namespaces to project destinations selected by name (#31523) (cherry-pick #31524 for 3.4) (#31559) (@argo-cd-cherry-pick-bot[bot])
* d8da2bc07bb438435c37654f1dceaea979a4c4ad: fix: refuse helm post-renderer in kustomize helm wrapper (@leoluz)
### Other work
* 4896c51b90fcefa10970463efc0c5e9d544d20c4: Merge pull request #31765 from leoluz/ghsa-patches-dec-15-2026-release-3.4 (@leoluz)
* d530ef2a22d0f080675e00c37deeb75f635db4ff: Merge pull request #31771 from argoproj/update-version-jq0xzsi (@leoluz)
* f4635ad257ccbd5f098e6e7537de0cbf3558c5c4: chore(ci): use curl instead of wget for renovate (cherry-pick #28459 for 3.4) (#31723) (@argo-cd-cherry-pick-bot[bot])

**Full Changelog**: https://github.com/argoproj/argo-cd/compare/v3.4.18...v3.4.19

<a href="https://argoproj.github.io/cd/"><img src="https://raw.githubusercontent.com/argoproj/argo-site/master/content/pages/cd/gitops-cd.png" width="25%" ></a>

