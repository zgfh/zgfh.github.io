来源: https://github.com/jenkinsci/jenkins/releases/tag/jenkins-2.595

# jenkinsci/jenkins jenkins-2.595 Release Notes

Published at: 2026-12-15T13:21:17Z

_This is an automatically generated changelog draft for Jenkins weekly releases.
See https://www.jenkins.io/changelog/2.595/ for the official changelog for this release._

## 🚀 New features and improvements

* Hide empty Legacy cards on the experimental job, build and agent pages (#28084) @timja, @claude
* Update tab design for new UIs (#28063) @janfaracik
* Add a Build Queue page under Nodes (#28051) @timja, @janfaracik
* Let users choose the experimental dashboard's default tab and how many items it loads at a time (#27935) @timja, @claude, @Copilot
* Drop Java 11 startup failure message (#28029) @MarkEWaite
* Increase density on desktop, decrease density on mobile (#27939) @janfaracik, @Copilot, @daniel-beck, @jenkins-release-bot, @MarkEWaite, @QuantumTandorisa, @timja, [@renovate[bot]](https://github.com/apps/renovate)
* New label page (#27587) @mawinter69, @Copilot, @MarkEWaite

## 🐛 Bug fixes

* [JENKINS-56357](https://issue-redirect.jenkins.io/issue/56357) - Return 404 from /jnlpJars/ without a file name (#28069) @TejasMehra
* Style tooltip of f:checkbox like other tooltips (#28065) @mawinter69
* Show the help of "Keep online while builds are running" (#28060) @satyadedeepya
* Fix trim being ignored for multiline text parameters (#28044) @jassu2244
* Fix offset and length slicing in ScriptListener.ListenerOutputStream#write (#28036) @Rucha0901
* Give the build to value.jelly in the Parameters dialog (#27885) @simonkundrik
* Fix the "Bring back online" split button on the experimental agent page (#28054) @janfaracik
* Highlight header actions on their subpages (#28047) @janfaracik
* [JENKINS-67184](https://issue-redirect.jenkins.io/issue/67184) - Return 400 from /iconSize when no size is given (#28019) @TejasMehra, @claude, @MarkEWaite
* Stop false readResolve warning when an agent uses the deprecated Slave constructor (#27997) @kccrcodes, @MarkEWaite
* Keep build history description images within their column (#27996) @Raam751, @MarkEWaite
* Fix broken changelog URL in Danish core update notification (#28008) @nisatsama, @MarkEWaite
* Fix CLI console tailing for empty and short logs (#27492) @Rauneet-coder

## 🌐 Localization and translation

* Fix broken changelog URL in Danish core update notification (#28008) @nisatsama, @MarkEWaite

## 👷 Changes for plugin developers

* Add a side panel to the experimental console page for plugins (#28055) @janfaracik

All contributors: @janfaracik, @jassu2244, @kccrcodes, @MarkEWaite, @mawinter69, @nisatsama, @Raam751, @Rauneet-coder, @Rucha0901, @satyadedeepya, @simonkundrik, @TejasMehra, @timja, @claude, @Copilot, @daniel-beck, @jenkins-release-bot, @QuantumTandorisa and [@renovate[bot]](https://github.com/apps/renovate)
