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

## Notes from the build

- iOS 27 APIs used: `AVAudioSession.didBecomeInactiveNotification` /
  `resumptionRecommendationNotification` (interruption handling), plus the Liquid Glass APIs
  introduced in iOS 26 that are unchanged in 27. No iOS 26 fallback path was needed.
- Metadata endpoint: `playlist.php` returns artist/title/cover per `channel_id`; polling it is the
  only way to get the current track because the MP3 streams do not carry ICY metadata.
- Screens captured by CI: stations, favorites, full player, search, mini player, light mode,
  largest accessibility text size, Reduce Transparency.
- Not verified in CI: real-device audio, lock screen / Control Center artwork, CarPlay.

## Round 2 notes

- Logos are scraped per channel page (`/fileadmin/user_upload/…440x440.jpg`) and only the URLs are
  committed. `LogoStore` caches in memory (NSCache) and on disk (Caches/station-logos).
- Volume row drives the *system* volume through a hidden `MPVolumeView` and reads
  `AVAudioSession.outputVolume` via KVO, so hardware keys stay in sync.
- Player mesh colours are derived from the artwork pixels (`PaletteExtractor`) and crossfade on
  track change; Reduce Transparency falls back to an opaque canvas.

## APIs and verification gaps (round 2)

iOS 27 specific: `AVAudioSession.didBecomeInactiveNotification` and
`resumptionRecommendationNotification` (interruption handling, replaces the deprecated
`InterruptionType` path). Everything else is iOS 26 Liquid Glass (`glassEffect`, `GlassEffectContainer`,
`tabViewBottomAccessory`) plus system SwiftUI (`UnevenRoundedRectangle`, `Menu`, `ShareLink`,
`presentationDetents`, `symbolEffect`), rendered with the iOS 27 glass appearance automatically.

Not verifiable in CI: hardware volume keys, lock-screen/Control Center, AirPlay routing, the
drag feel of the sheet, marquee motion, menu actions and sleep-timer expiry. Screenshots cover
layout, logos, paused scale state, station sheet, light mode, XXL text and Reduce Transparency.
