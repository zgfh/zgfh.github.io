来源: https://github.com/jenkinsci/jenkins/releases/tag/jenkins-2.594

# jenkinsci/jenkins jenkins-2.594 Release Notes

Published at: 2026-12-08T14:06:40Z

_This is an automatically generated changelog draft for Jenkins weekly releases.
See https://www.jenkins.io/changelog/2.594/ for the official changelog for this release._

## 🎉 Major features and improvements

* Drill into folders, jobs and Manage Jenkins in the Command Palette (#27918) @janfaracik

## 🚀 New features and improvements

* Nodes and Logs pages are now drillable in Command Palette (#27982) @janfaracik
* Show experimental Tabs in Command Palette (#27983) @janfaracik
* Refine UX of dropdowns (#27925) @janfaracik
* Display active system notifications badge on System management link (#27448) @Kanhaiya76618, @MarkEWaite

## 🐛 Bug fixes

* Return 400 for an unknown RSS feed flavor instead of a NullPointerException (#27993) @kccrcodes
* Fix NullPointerException in Job#doRssChangelog for non-AbstractBuild runs (#27971) @shabnam311
* Fix build names showing as HTML entities on the Build Time Trend page (#27964) @simonkundrik
* [JENKINS-31511](https://issue-redirect.jenkins.io/issue/31511) - Do not match hidden text in the plugin manager filter (#27445) @Bryandero98
* Show help for Maven build step fields without the Maven Integration plugin (#27830) @Kaushalt2004

## 👷 Changes for plugin developers

* `AgentToControllerCallable` (#27430) @jglick

All contributors: @Bryandero98, @janfaracik, @jglick, @Kanhaiya76618, @Kaushalt2004, @kccrcodes, @shabnam311, @simonkundrik and @MarkEWaite
