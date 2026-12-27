# Bắp Phim — iPadOS Web App

A lightweight WKWebView wrapper for https://bapphim.com/ with native iOS HTML5 video full-screen handling and a web-player fallback.

## Design

- The website remains the primary UI; no custom browsing chrome.
- `WKWebView` renders the site and preserves its cookies/session.
- `allowsInlineMediaPlayback = false` asks WebKit to present HTML5 video in the system full-screen player when the site/player supports it.
- If a site uses an iframe/custom player or a non-standard streaming implementation, playback remains in the website player (fallback). This app does **not** extract protected stream URLs or bypass site restrictions.
- Camera/microphone permission prompts are delegated to iPadOS and require the website to request access over HTTPS.
- No third-party frameworks.

## Requirements

- macOS with Xcode 15 or newer recommended.
- iPadOS 16.5.1 target device (deployment target is iOS 15.0).
- Bundle identifier default: `vn.hoanganh.bapphim`.
- App display name: `Bắp Phim`.

## Build in Xcode

1. Open `BapPhim.xcodeproj`.
2. Select the `BapPhim` target and set your own signing team if using normal developer installation.
3. Choose a generic iOS/iPadOS device or a connected iPad.
4. Product → Archive.
5. Distribute App → Development / Ad Hoc as appropriate.

## Build an unsigned IPA for TrollStore (macOS)

TrollStore installation is device/OS dependent. The workflow below packages an unsigned `.app` into an IPA; it does not certify compatibility with every TrollStore version.

```bash
xcodebuild \
  -project BapPhim.xcodeproj \
  -scheme BapPhim \
  -configuration Release \
  -sdk iphoneos \
  -destination 'generic/platform=iOS' \
  -derivedDataPath build \
  CODE_SIGNING_ALLOWED=NO \
  build

APP_PATH="build/Build/Products/Release-iphoneos/BapPhim.app"
mkdir -p Payload
cp -R "$APP_PATH" Payload/
/usr/bin/zip -qry BapPhim-unsigned.ipa Payload
rm -rf Payload
```

Install `BapPhim-unsigned.ipa` through TrollStore only if your installed TrollStore/iPadOS combination accepts it. Keep a copy of the source project.

## GitHub Actions

The workflow `.github/workflows/build-unsigned-ipa.yml` builds an unsigned IPA on a macOS runner and uploads it as an artifact. Download the artifact from the completed workflow run.

## Notes / limitations

- WebKit's system video presentation is not a universal AVPlayer handoff API. Standard HTML5 video is the intended path; custom players, DRM, iframe restrictions, and some HLS/JS players may remain in the web player.
- `AVPlayer` cannot safely/legitimately take over an arbitrary site's protected playback without the site's cooperation. The app therefore uses WebKit's native media presentation instead of scraping stream URLs.
- Pinch-to-zoom on video is controlled by the website/player. This starter does not inject scripts into third-party players.
- Background audio and Picture in Picture depend on the stream/player and iPadOS policies; they are not guaranteed.
- Microphone/camera access requires explicit user approval and a secure origin. No permission is granted automatically.
