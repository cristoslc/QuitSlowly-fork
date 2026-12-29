# AGENTS.md

This file is this project's agent charter, the per-project twin of the global agents constitution; the two-layer naming is ruled 2026-12-29 (`dl-20261229T155736-2563`) and defined in `~/.agents/agents-md-detail/new-project-scaffolding.md`.

Fork of [wittyv/QuitSlowly](https://github.com/wittyv/QuitSlowly), which is itself a patch fork of [dteoh/SlowQuitApps](https://github.com/dteoh/SlowQuitApps). This fork adds the icon of the target application to the quit overlay, so the app being quit is visible even when it has no windows.

The overlay renders a circular progress ring (SQAOverlayView) plus the app title; the app icon sits in the middle of the ring. Data flow: SQAAppDelegate.cmdQPressed → SQAOverlayViewInterface.showOverlay:withTitle:withIcon: → SQAOverlayWindowController → SQAOverlayView.setAppIcon:.

## Test command

```
xcodebuild test -project SlowQuitApps.xcodeproj -scheme SlowQuitApps -destination 'platform=macOS'
```

Run from the repository root. The test bundle (SlowQuitAppsTests) hosts inside the app target; the shared scheme at `SlowQuitApps.xcodeproj/xcshareddata/xcschemes/SlowQuitApps.xcscheme` wires the test action.

## Operating constraints

- Never launch the built app during automated work: registering its Cmd-Q event tap takes over the global Cmd-Q shortcut for the whole machine.
- `defaults` preferences live under the bundle ID `com.dteoh.SlowQuitApps`.

## Upstream quirk fixed

Upstream's project references `SQAPreferencesWindowController.h/.m`, which are not part of the repository tree; the references were removed from `project.pbxproj` so the project builds from committed sources only.
