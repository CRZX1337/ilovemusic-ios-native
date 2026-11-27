# I Love Music — native iOS radio

SwiftUI iPhone app for the German web radio network **I Love Music** (46 live channels).
Target iOS 27, Liquid Glass, no web views, no third-party packages.

## What is real here

- Stream and channel data come from the public player API (`listChannels.php`, `playlist.php`),
  verified 2026-11-27: every endpoint answers `200 audio/mpeg` over **HTTPS**, so the app needs
  no ATS exception.
- Streams carry no in-band ICY metadata (`icy-metaint: 0`); the now-playing title is polled from
  the station's playlist endpoint and mapped by `channel_id`.
- Artwork cards are deterministic station gradients; the full player shows the broadcaster's real
  cover image when one exists.

## Stack

- SwiftUI only, `AVPlayer` + `AVAudioSession(.playback)` + `MPNowPlayingInfoCenter` /
  `MPRemoteCommandCenter`, background audio mode.
- Liquid Glass: `GlassEffectContainer`, `glassEffectID`, `.buttonStyle(.glass)`,
  `tabViewBottomAccessory` with `tabViewBottomAccessoryPlacement`, `tabBarMinimizeBehavior`.
- Accessibility: Dynamic Type, Dark Mode, Reduce Transparency fallback, Reduce Motion.

## Build

CI only (Linux host): `.github/workflows/ci.yml` builds on `xcode-27` and captures
simulator screenshots.

```
xcodebuild -project ILoveMusic.xcodeproj -scheme ILoveMusic \
  -destination "generic/platform=iOS Simulator" CODE_SIGNING_ALLOWED=NO build
```

Launch arguments for deterministic screens: `-startTab stations|favorites|search`,
`-seedFavorites 1`, `-demoPlayer 1`, `-openPlayer 1`.
