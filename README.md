<p align="center">
  <img src="assets/banner.svg" alt="Geometry Dash on Wear OS" width="100%" />
</p>

<p align="center">
  <strong>Verified tutorial to install Geometry Dash 2.11 (32-bit) on Wear OS smartwatches</strong><br/>
  <sub>Patches <code>targetSdkVersion</code> 16 → 24 with apktool and signs with uber-apk-signer</sub>
</p>

<p align="center">
  <a href="https://github.com/Israleche/geometry-dash-wear-os/releases"><img src="https://img.shields.io/badge/version-1.0.0-blue?style=flat-square" alt="Version" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-green?style=flat-square" alt="License" /></a>
  <a href="https://github.com/Israleche/geometry-dash-wear-os/actions"><img src="https://img.shields.io/github/actions/workflow/status/Israleche/geometry-dash-wear-os/validate.yml?style=flat-square&label=CI" alt="CI" /></a>
  <a href="https://github.com/Israleche/geometry-dash-wear-os/discussions"><img src="https://img.shields.io/badge/discussions-join-8A2BE2?style=flat-square" alt="Discussions" /></a>
</p>

---

## Why this tutorial is needed

Most Wear OS smartwatches have a double technical restriction that prevents installing Geometry Dash normally:

1. **They are 32-bit only** (`armeabi-v7a`). Modern Geometry Dash builds (2.2+) are compiled **arm64 only**, so they cannot run.
2. **They run modern Android** (SDK 28+), which requires apps to target `targetSdkVersion >= 24`. The last 32-bit build (2.1/2.11) targets SDK 16, too old.

The solution is to **patch the `targetSdkVersion`** of the 2.11 build (the last one compatible with 32-bit) and re-sign it. This tutorial guides you step by step.

> **Status:** ✅ Tested and working on 2026-08-14 on a **Galaxy Watch 5 Pro (SM-R920)** running Android 16. The game runs stable. The same steps apply to any 32-bit Wear OS watch.

---

## Compatible watches

This tutorial works on any **32-bit Wear OS** watch. Confirmed and tested on:

- ✅ **Galaxy Watch 5 Pro (SM-R920)** — Android 16 — verified working

Other 32-bit Wear OS watches (Galaxy Watch 4/5, older TicWatch models, etc.) should work with the same steps. See [docs/02-diagnose-watch.md](docs/02-diagnose-watch.md) to confirm your watch is 32-bit.

---

## Prerequisites

| Requirement | Detail |
|-------------|--------|
| Watch | Any 32-bit Wear OS watch (e.g. Galaxy Watch 5 Pro) |
| PC | Windows with PowerShell 7+ |
| ADB | Android platform-tools |
| Java | JDK 17+ (for apktool) |
| Tools | apktool + uber-apk-signer (downloaded in the tutorial) |
| APK | Geometry Dash 2.11 (32-bit) — see [docs/03-obtain-apk.md](docs/03-obtain-apk.md) |

> **Legal note:** This tutorial is for installing a copy of Geometry Dash that you **already own** (bought on Google Play/Steam) on an additional device. It does not promote piracy or distribute the game.

---

## Quick start (summary)

1. **Diagnose your watch** — confirm it is 32-bit → [docs/02-diagnose-watch.md](docs/02-diagnose-watch.md)
2. **Get the 2.11 APK** (32-bit) → [docs/03-obtain-apk.md](docs/03-obtain-apk.md)
3. **Patch the targetSdkVersion** with apktool → [docs/04-patch-apk.md](docs/04-patch-apk.md)
4. **Install on the watch** over ADB → [docs/05-install.md](docs/05-install.md)

Or use the automated scripts in [`scripts/`](scripts/).

---

## Detailed guide

| Step | Document |
|------|----------|
| 1. Prerequisites and tools | [docs/01-prerequisites.md](docs/01-prerequisites.md) |
| 2. Diagnose the watch (ABI/SDK) | [docs/02-diagnose-watch.md](docs/02-diagnose-watch.md) |
| 3. Obtain the 2.11 APK | [docs/03-obtain-apk.md](docs/03-obtain-apk.md) |
| 4. Patch the targetSdkVersion | [docs/04-patch-apk.md](docs/04-patch-apk.md) |
| 5. Install and verify | [docs/05-install.md](docs/05-install.md) |
| Troubleshooting | [docs/troubleshooting.md](docs/troubleshooting.md) |

---

## Automated scripts

| Script | Function |
|--------|----------|
| [`scripts/patch-apk.ps1`](scripts/patch-apk.ps1) | Patches the targetSdkVersion of an APK and signs it |
| [`scripts/install-to-watch.ps1`](scripts/install-to-watch.ps1) | Installs the APK on the watch and verifies |

---

## Project structure

```
geometry-dash-wear-os/
├── .github/
│   ├── ISSUE_TEMPLATE/        # Bug report and feature request templates
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── workflows/
│       └── validate.yml       # CI: validates .ps1 script syntax
├── assets/
│   └── banner.svg             # README banner
├── docs/                      # Detailed step-by-step guide
│   ├── 01-prerequisites.md
│   ├── 02-diagnose-watch.md
│   ├── 03-obtain-apk.md
│   ├── 04-patch-apk.md
│   ├── 05-install.md
│   └── troubleshooting.md
├── scripts/                   # Reusable PowerShell scripts
│   ├── patch-apk.ps1
│   └── install-to-watch.ps1
├── CHANGELOG.md               # Change history
├── CODE_OF_CONDUCT.md
├── CONTRIBUTING.md            # Contribution guide
├── LICENSE                    # MIT
├── README.md
└── SECURITY.md                # Security policy
```

---

## Limitations and warnings

- **Debug signature:** the patched APK is signed with a debug key. **It will not accept Play Store updates on top of it** (you'd have to uninstall first).
- **Security:** download the APK only from sources you trust and **always verify it** (ZIP integrity + antivirus) before installing.
- **Permissions:** as an old app, some permissions (phone state) may not activate, but core gameplay works.
- **Round screen:** it's a landscape fullscreen app; it renders small on the round watch screen but is playable.

---

## Contributing

Found a bug, have an idea, or want to improve the scripts? Your help is welcome!

- Report a problem → [Issues](https://github.com/Israleche/geometry-dash-wear-os/issues)
- Share ideas and questions → [Discussions](https://github.com/Israleche/geometry-dash-wear-os/discussions)
- Contribution guide → [CONTRIBUTING.md](CONTRIBUTING.md)
- Code of conduct → [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md)
- Security policy → [SECURITY.md](SECURITY.md)

---

## License

This tutorial is released under the [MIT license](LICENSE). The Geometry Dash game is owned by **RobTop Games**.

---

*Generated and verified with ❤️ — 2026-08-14*