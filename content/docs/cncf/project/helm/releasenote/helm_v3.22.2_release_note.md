来源: https://github.com/helm/helm/releases/tag/v3.22.2

# helm/helm v3.22.2 Release Notes

Published at: 2026-12-06T22:46:42Z

Helm v3.22.2 is a security release. Users are encouraged to upgrade to mitigate reported security vulnerabilities.

The community keeps growing, and we'd love to see you there!

- Join the discussion in [Kubernetes Slack](https://kubernetes.slack.com):
  -  for questions and just to hang out
  -  for discussing PRs, code, and bugs
- Test, debug, and contribute charts: [ArtifactHub/packages](https://artifacthub.io/packages/search?kind=0)

## Notable Changes

Please see the related GHSA's for full details:

https://github.com/helm/helm/security/advisories/GHSA-2hw7-vh8c-mm54
https://github.com/helm/helm/security/advisories/GHSA-93vf-7wpc-3qjq
https://github.com/helm/helm/security/advisories/GHSA-7jrj-346p-74mh
https://github.com/helm/helm/security/advisories/GHSA-pc4m-vgvp-h97q
https://github.com/helm/helm/security/advisories/GHSA-57p9-mwjh-ccg7
https://github.com/helm/helm/security/advisories/GHSA-qjw6-785x-f32h
https://github.com/helm/helm/security/advisories/GHSA-h9jf-x595-f46h

(a blog post will be written with an overview and these release notes updated with the link once published)

## Installation and Upgrading

Download Helm v3.22.2. The common platform binaries are here:

- [MacOS amd64](https://get.helm.sh/helm-v3.22.2-darwin-amd64.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-darwin-amd64.tar.gz.sha256sum) / 207f2af3587941c4556e78ed8ef00ec6cefd0c4bb9e467aed7e468c2038b7896)
- [MacOS arm64](https://get.helm.sh/helm-v3.22.2-darwin-arm64.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-darwin-arm64.tar.gz.sha256sum) / b27f240a5dd58a5a13173b90427fcd6a231f99dc8f3a5ae0246bac3766d0f189)
- [Linux amd64](https://get.helm.sh/helm-v3.22.2-linux-amd64.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-linux-amd64.tar.gz.sha256sum) / ceb5ab7ba9f8e973a79c23fe68b5932dbf4f943cb2de0679aaf54e68794a9ffd)
- [Linux arm](https://get.helm.sh/helm-v3.22.2-linux-arm.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-linux-arm.tar.gz.sha256sum) / 268c5dcf8dfe561a43d706bcdb8b93bd0ee8702682f2c8e6b371f222dd67dfdd)
- [Linux arm64](https://get.helm.sh/helm-v3.22.2-linux-arm64.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-linux-arm64.tar.gz.sha256sum) / 1206981b10ab2ec836a94c9b9041712baf465d58bf89841d57366d4e04c80e7d)
- [Linux i386](https://get.helm.sh/helm-v3.22.2-linux-386.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-linux-386.tar.gz.sha256sum) / 002dd6526e704e8b68ee072aca9346cda8409c1fe3983a562f0531ae47341edb)
- [Linux ppc64le](https://get.helm.sh/helm-v3.22.2-linux-ppc64le.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-linux-ppc64le.tar.gz.sha256sum) / 05ca6746929e80b7589ae91cdbf4973535b0e59f4f873c12ea963cdd78a801dd)
- [Linux s390x](https://get.helm.sh/helm-v3.22.2-linux-s390x.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-linux-s390x.tar.gz.sha256sum) / 4e4ad2436aa02594613d2e51b840d66869d2cd4ec22cd4d9f044f53df2cb0c1c)
- [Linux riscv64](https://get.helm.sh/helm-v3.22.2-linux-riscv64.tar.gz) ([checksum](https://get.helm.sh/helm-v3.22.2-linux-riscv64.tar.gz.sha256sum) / 3c941a1becda174203557ecd9d347e0c089192d8f87b876430923176fb5d2379)
- [Windows amd64](https://get.helm.sh/helm-v3.22.2-windows-amd64.zip) ([checksum](https://get.helm.sh/helm-v3.22.2-windows-amd64.zip.sha256sum) / 2e61fef33f1cf2ba7ec08e6d17b7863d5b1ce1a008bef8a5077237fedce1e33d)
- [Windows arm64](https://get.helm.sh/helm-v3.22.2-windows-arm64.zip) ([checksum](https://get.helm.sh/helm-v3.22.2-windows-arm64.zip.sha256sum) / e27ce6fbff78c6fc010e7fa670cf1a07f699fbb2ce2fb70377b153dc023e42da)

The [Quickstart Guide](https://helm.sh/docs/intro/quickstart/) will get you going from there. For **upgrade instructions** or detailed installation notes, check the [install guide](https://helm.sh/docs/intro/install/). You can also use a [script to install](https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3) on any system with `bash`.

## What's Next

- 3.22.3 will contain only bug fixes.
- 3.23.2 is the next feature release. This release will focus on ...

## Changelog

- [dev-v3] test(registry): don't assume an empty credentials store in EmptyScopeMatchesNothing (#33020) 408a02119ceab973b89c93f17bd2b00400dc9ae5 (George Jenkins)
- Merge commit from fork 3b71ceed15ea004717eaa555769055481ee8c4ab (George Jenkins)
- Merge commit from fork 1e0e31de213d51003070bf1beb1b924bd2fcd1d6 (George Jenkins)
- Merge commit from fork a9678682974aaa4e403b829b1e74b744939213b8 (Andrew Block)
- Merge commit from fork b27c788c97e746d9e6589d0b3463cd9491780354 (George Jenkins)
- Merge commit from fork a11dcb48e680ba7e721a29092b1b97cc0be2a14c (George Jenkins)
- Merge commit from fork 0d8770aee947b79efe57615800b2214eebf7bcae (George Jenkins)

**Full Changelog**: https://github.com/helm/helm/compare/v3.22.1...v3.22.2