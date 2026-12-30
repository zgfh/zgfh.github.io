来源: https://github.com/jenkinsci/jenkins/releases/tag/jenkins-2.596

# jenkinsci/jenkins jenkins-2.596 Release Notes

Published at: 2026-12-22T20:50:27Z

_This is an automatically generated changelog draft for Jenkins weekly releases.
See https://www.jenkins.io/changelog/2.596/ for the official changelog for this release._

## 🎉 Major features and improvements

* Enable experimental Job UI by default (#27447) @janfaracik, @timja

## 🚀 New features and improvements

* Improve experimental UI for mobile devices (#27930) @janfaracik
* Cache view page and help file lookups of descriptors (#28133) @timja, @claude
* Add system property to disable all update-site refreshes (#28124) @sboardwell, agent, @claude, @Copilot, @MarkEWaite
* Add an annotations card to the new job and build pages (#28140) @timja, @claude
* Use consistent subtle borders for alerts, badges and the restart notice (#28167) @janfaracik
* Show why a build was interrupted in the details of the new build page (#28125) @timja, @claude
* Bundle legacy scripts with Webpack and re-enable JS minification (#27828) @janfaracik
* Use a full-size cancel button for queued builds in the experimental job UI (#28086) @janfaracik
* Hide the side panel on freestyle job and build pages with the new experimental UI (#28132) @janfaracik
* Hide the keep forever badge in the experimental job UI (#28145) @janfaracik
* Leave artifacts to the build on the new job page (#28094) @timja, @claude
* Add an Artifacts tab to the new build page (#28093) @timja, @claude, @janfaracik
* Write API token usage statistics at most every 10 seconds (#28118) @timja
* Send binary files to the file itself from *view* (#28091) @timja, @claude
* Show a disabled banner on the new job page (#28107) @timja
* Compute plugin security warnings once per request (#28119) @timja, @claude

## 🐛 Bug fixes

* Prevent HeadBufferingStream.fillSide from reading past the buffer after a short read (#28181) @pradeep123935
* fix '12 month' in Util.getTimeSpanString (#27995) @laraibtariq5272421, Laraib, @MarkEWaite
* Close dialogs before removing them to restore the focus (#28192) @uhafner, @claude
* Size image icons of tabs like symbols (#28155) @timja, @claude
* Show the icons of plugin actions in menus under a context path (#28154) @timja, @claude
* Count failed boot attempts in non-English locales (#28188) @monkcodesgit
* Check log record list bounds before mapping indices into the ring buffer (#28195) @pradeep123935
* Return 404 instead of HTTP 500 for /cli/command without a command name (#28163) @thswlsqls, @MarkEWaite
* Hide the Default Views Tab Bar preference when there is nothing to choose (#28147) @janfaracik
* Use Locale.ROOT for the remaining case conversions in core (#28180) @monkcodesgit
* Remove the empty gap in confirmation dialogs opened from the app bar (#28087) @janfaracik
* Only show the full project name when a display name differs (#28113) @janfaracik
* Read plugin deprecation notices from the enclosing UpdateSite (#28108) @simonkundrik
* Fix tab styling on the experimental dashboard (#28130) @janfaracik

## 🌐 Localization and translation

* Remove obsolete JENKINS_HOME instructions from localized help (#28187) @thswlsqls

## 👷 Changes for plugin developers

* Let plugins render files, such as Markdown (#28096) @timja, @claude
* Add an annotations card to the new job and build pages (#28140) @timja, @claude
* Let plugins choose the icons of files (#28095) @timja, @claude

All contributors: @janfaracik, @laraibtariq5272421, @monkcodesgit, @pradeep123935, @sboardwell, @simonkundrik, @thswlsqls, @timja, @uhafner, agent, @claude, @Copilot, Laraib and @MarkEWaite
