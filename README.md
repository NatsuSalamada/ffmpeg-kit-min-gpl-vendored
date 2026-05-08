# ffmpeg-kit-min-gpl-vendored

A vendored copy of the **`ffmpeg_kit_flutter_min_gpl` 6.0.3** Flutter
plugin (originally by [arthenica](https://github.com/arthenica/ffmpeg-kit))
plus its platform interface, kept here so Flutter projects can keep
building after upstream was archived and the GitHub Releases that
hosted the iOS xcframework were removed.

Consume it as a `git:` dependency from your app's `pubspec.yaml`:

```yaml
dependencies:
  ffmpeg_kit_flutter_min_gpl:
    git:
      url: https://github.com/<owner>/ffmpeg-kit-min-gpl-vendored.git
      ref: main
      path: ffmpeg_kit_flutter_min_gpl
```

## Why vendored

- Upstream `arthenica/ffmpeg-kit` was archived in mid-2025 and the
  release assets were deleted. `pod install` against the pub.dev
  package now returns 404.
- The maintained sk3llo fork (`ffmpeg_kit_flutter_new_min_gpl`) does
  not yet ship an `arm64-simulator` slice required by Xcode 26+,
  breaking iOS 26 simulator builds.
- Keeping a frozen copy here guarantees binaries stay reachable
  without bloating the consuming app's repo with 243 MB of native
  artefacts.

## Layout

```
ffmpeg_kit_flutter_min_gpl/             # Flutter plugin (Dart + native)
ffmpeg_kit_flutter_platform_interface/  # platform interface stub
```

`ffmpeg_kit_flutter_min_gpl/ios/Frameworks/` and
`android/src/main/jniLibs/` hold pre-compiled binaries — that's why
this lives in its own repo.

## License

`ffmpeg_kit_flutter_min_gpl` is **LGPL-3.0**. See the `LICENSE` files
inside each module for the original terms.
