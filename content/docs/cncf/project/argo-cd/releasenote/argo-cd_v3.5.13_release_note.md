来源: https://github.com/argoproj/argo-cd/releases/tag/v3.5.13

# argoproj/argo-cd v3.5.13 Release Notes

Published at: 2026-12-15T18:09:44Z

## Quick Start

### Non-HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.5.13/manifests/install.yaml
```

### HA:

```shell
kubectl create namespace argocd
kubectl apply -n argocd --server-side --force-conflicts -f https://raw.githubusercontent.com/argoproj/argo-cd/v3.5.13/manifests/ha/install.yaml
```

## Release Signatures and Provenance

All Argo CD container images are signed by cosign.  A Provenance is generated for container images and CLI binaries which meet the SLSA Level 3 specifications. See the [documentation](https://argo-cd.readthedocs.io/en/stable/operator-manual/signed-release-assets) on how to verify.

## Release Notes Blog Post
For a detailed breakdown of the key changes and improvements in this release, check out the [official blog post](https://blog.argoproj.io/argo-cd-v3-0-release-candidate-a0b933f4e58f)

## Upgrading

If upgrading from a different minor version, be sure to read the [upgrading](https://argo-cd.readthedocs.io/en/stable/operator-manual/upgrading/overview/) documentation.

## Changelog
### Bug fixes
* 275d0b1d0f9c9de1f8e42d4e48533c1a6bf5e346: fix(appset): enforce maxUpdate admission on the Synced shortcut in progressive sync (#30947) (cherry-pick #30988 for 3.5) (#31557) (@ppapapetrou76)
* a4f8fa7dc10f0449b50120d62a0b2ab0ee619197: fix(badge): escape text inserted into the status badge SVG (@crenshaw-dev)
* b6fd20ddf3ab5f554905acfaefab9fe8b798e95d: fix(extension): don't forward client-supplied Argo CD headers to backends (@crenshaw-dev)
* 8287ce24a7c08982c5f617eefb89090a323d6572: fix(git): refuse implicit bare repositories (@crenshaw-dev)
* db0c2be96a7e4bdcd416d9387849de7687c8d7cf: fix(server): prevent stack overflow in PodLogs on cyclic parentRefs (#31544) (cherry-pick #31545 for 3.5) (#31741) (@argo-cd-cherry-pick-bot[bot])
* 422428ba69e8cf5237d518bf1d5981bbb1cba82b: fix(ui): hide the Azure Workload Identity option for OCI repositories (#24432) (cherry-pick #31345 for 3.5) (#31620) (@atiasadir)
* f0bb58d6abd9f69e8470488595bb35e164bb97be: fix: ARGOCD_GPG_ENABLED=false only skips the first source integrity check (#31686) (cherry-pick #31689 for 3.5) (#31728) (@argo-cd-cherry-pick-bot[bot])
* 5d04cefdf526826f1b72977fd6067b269e364ea0: fix: apply negated namespaces to project destinations selected by name (#31523) (cherry-pick #31524 for 3.5) (#31561) (@argo-cd-cherry-pick-bot[bot])
* e212c9cd2c279a39902b0ec4bc5d1b824d0c5fd7: fix: refuse helm post-renderer in kustomize helm wrapper (@leoluz)
### Other work
* f298a9b6860e06ee3f046ce7a4da7530105f4020: Merge pull request #31764 from leoluz/ghsa-patches-dec-15-2026-release-3.5 (@leoluz)
* f87a65d031c05b932f7b686d9046a8273392489a: chore(ci): use curl instead of wget for renovate (cherry-pick #28459 for 3.5) (#31724) (@argo-cd-cherry-pick-bot[bot])
* f06be9c84754e68044daa1c816a003d127739643: chore: bump version to 3.5.13 on release-3.5 branch (#31770) (@github-actions[bot])

**Full Changelog**: https://github.com/argoproj/argo-cd/compare/v3.5.12...v3.5.13

<a href="https://argoproj.github.io/cd/"><img src="https://raw.githubusercontent.com/argoproj/argo-site/master/content/pages/cd/gitops-cd.png" width="25%" ></a>

