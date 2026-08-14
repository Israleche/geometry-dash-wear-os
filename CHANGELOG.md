# Changelog

All notable changes to this tutorial are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

---

## [1.0.0] - 2026-08-14

Initial public release.

### Changed

- All documentation, scripts, and comments translated to English.
- Documentation files renamed to English names (`01-prerequisites.md`,
  `02-diagnose-watch.md`, `03-obtain-apk.md`, `04-patch-apk.md`,
  `05-install.md`).
- Tutorial generalized to cover **any 32-bit Wear OS watch**, with the
  **Galaxy Watch 5 Pro (SM-R920)** documented as the tested and verified
  device.

### Added

- Complete step-by-step tutorial to install Geometry Dash 2.11 (32-bit) on
  a Galaxy Watch 5 Pro (SM-R920) running Android 16 / Wear OS.
- Explanation of the double restriction: 32-bit-only watch (`armeabi-v7a`)
  plus Android 16 requiring `targetSdkVersion >= 24`.
- Six documentation guides under `docs/`:
  - Prerequisites and tooling setup.
  - How to diagnose the watch (ABI + SDK).
  - How to obtain and verify the Geometry Dash 2.11 APK.
  - How to patch `targetSdkVersion` 16 -> 24 with apktool.
  - How to install and verify via ADB.
  - Troubleshooting for common errors.
- Two reusable PowerShell scripts under `scripts/`:
  - `patch-apk.ps1`: decompiles, patches, recompiles, and signs the APK.
  - `install-to-watch.ps1`: installs and verifies the APK on the watch.
- MIT license with a legal note clarifying the tutorial does not distribute
  the game and is intended for owners of a legitimate copy.
- CI workflow (`validate.yml`) that parses every `scripts/*.ps1` on both
  PowerShell 5.1 and PowerShell 7.
- Issue templates (bug report, feature request), pull request template,
  contributing guide, code of conduct, and security policy.

### Known Limitations

- The patched APK is signed with a debug key, so it will not accept Play
  Store updates on top of it (uninstall first).
- The game is a landscape fullscreen app; it renders small on the round
  watch screen but is playable.
- Some legacy permissions (phone state) may not activate, but core gameplay
  works.