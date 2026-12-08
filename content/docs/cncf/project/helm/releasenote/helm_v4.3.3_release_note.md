来源: https://github.com/helm/helm/releases/tag/v4.3.3

# helm/helm v4.3.3 Release Notes

Published at: 2026-12-06T22:37:48Z

Helm v4.3.3 is a security release. Users are encouraged to upgrade to mitigate reported security vulnerabilities.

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

Download Helm v4.3.3. The common platform binaries are here:

- [MacOS amd64](https://get.helm.sh/helm-v4.3.3-darwin-amd64.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-darwin-amd64.tar.gz.sha256sum) / 5507653dc84c6df03802241446486777b421737ea15cf16f5bc59db8b31244fe)
- [MacOS arm64](https://get.helm.sh/helm-v4.3.3-darwin-arm64.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-darwin-arm64.tar.gz.sha256sum) / f9159afca8952e25e7fd4f9b74b07cb402b11a6c38c5366f930cfd2ef27f5462)
- [Linux amd64](https://get.helm.sh/helm-v4.3.3-linux-amd64.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-amd64.tar.gz.sha256sum) / 6cdf79e68da335e67f615c89c9ff090ff4733dbfef5ee8fd5f93ffbdd7460656)
- [Linux arm](https://get.helm.sh/helm-v4.3.3-linux-arm.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-arm.tar.gz.sha256sum) / 747d3a201387f067c263c4a1f4262215fb4484434c39fe83f148dfe318776c7b)
- [Linux arm64](https://get.helm.sh/helm-v4.3.3-linux-arm64.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-arm64.tar.gz.sha256sum) / 4df87b2eb63600185b960efb3eb16524e4cc50a0165555943639fae4ca462637)
- [Linux i386](https://get.helm.sh/helm-v4.3.3-linux-386.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-386.tar.gz.sha256sum) / b31d9e3ca7271e2ac299022e6b28cd364d5ec3c83a8346b3e9d66dda0a430f91)
- [Linux loong64](https://get.helm.sh/helm-v4.3.3-linux-loong64.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-loong64.tar.gz.sha256sum) / b8dba892dff4cb7dd128aa222edbe02b739dcf675ff10aacf122658ebfddd344)
- [Linux ppc64le](https://get.helm.sh/helm-v4.3.3-linux-ppc64le.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-ppc64le.tar.gz.sha256sum) / 5aac63dde5f64ba186985b4410a04e582cafa2009a3fbf4c3647dc113d7a4982)
- [Linux s390x](https://get.helm.sh/helm-v4.3.3-linux-s390x.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-s390x.tar.gz.sha256sum) / 29c62fadb96944fe5f058f2cd51f672add647bb8d3244e6d8935be168b34eede)
- [Linux riscv64](https://get.helm.sh/helm-v4.3.3-linux-riscv64.tar.gz) ([checksum](https://get.helm.sh/helm-v4.3.3-linux-riscv64.tar.gz.sha256sum) / e5f4329fe9d14c03792786b6ed80ea37f064d10de0c9d3f4b402ba317da98f0b)
- [Windows amd64](https://get.helm.sh/helm-v4.3.3-windows-amd64.zip) ([checksum](https://get.helm.sh/helm-v4.3.3-windows-amd64.zip.sha256sum) / ba71dfd72058f833fdbda342c8679afe934e5685b453c8adb5eea32ed56b8d18)
- [Windows arm64](https://get.helm.sh/helm-v4.3.3-windows-arm64.zip) ([checksum](https://get.helm.sh/helm-v4.3.3-windows-arm64.zip.sha256sum) / 1ceedde39647d3ea2a06d1d2af3ef0e9133834400948339243c0032fb6b0a074)

The [Quickstart Guide](https://helm.sh/docs/intro/quickstart/) will get you going from there. For **upgrade instructions** or detailed installation notes, check the [install guide](https://helm.sh/docs/intro/install/). You can also use a [script to install](https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-4) on any system with `bash`.

## What's Next

- 4.3.4 will contain only bug fixes.
- 4.4.3 is the next feature release.

## Changelog

- test(registry): don't assume an empty credentials store in EmptyScopeMatchesNothing (#33019) cd79a8946f4c14b5c153fe988f14d0b2fe32f11c (George Jenkins)
- fix(downloader): pass getter options when fetching cached provenance 06c5608c86bd26328b043cbefa609f44944db919 (cuishuang)
- Merge commit from fork 08dea4c3970b06a47bdefef4c2b72474a5324824 (George Jenkins)
- Merge commit from fork a325cf23edfe250a0cf18f1b0e4e817a92455d5d (George Jenkins)
- Merge commit from fork a745bb490a6ae16d49ed3db97db9685a2945be78 (Andrew Block)
- Merge commit from fork e15ce86cd2cdca5eafabfb1a92832214a8d0d3c8 (George Jenkins)
- Merge commit from fork 320ddbe98865ead8df01936bdd0b46cb8707b3ea (George Jenkins)
- Merge commit from fork faac088e4749be33b1117ddca49c8b89cafa1b1a (George Jenkins)
- Merge commit from fork 6bb0ced4f31e88d1a168708afd85af1674f6bf9a (George Jenkins)

**Full Changelog**: https://github.com/helm/helm/compare/v4.3.2...v4.3.3