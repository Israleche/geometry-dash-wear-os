# Case Log — Patched APKs for Wear OS (Minecraft PE & Subway Surfers)

> **Status:** ✅ Patched and signed, ready to install. Not yet installed on a watch.
> **Date:** 2026-08-17
> **Scope:** Extends the Geometry Dash tutorial to two more 32-bit games using the same `targetSdkVersion` patch technique.

---

## 1. What was done

Two 32-bit (`armeabi-v7a`) games were patched so they can install on modern Wear OS watches (Android 16 / SDK 36), following the exact technique documented for Geometry Dash in `04-patch-apk.md`:

1. **Decompiled** each APK with `apktool`.
2. **Raised `targetSdkVersion` to 24** (the minimum Android 16 requires) in `apktool.yml`.
3. **Recompiled** with apktool.
4. **Signed** with `uber-apk-signer` (v1 + v2 + v3, aligned + debug-signed).

The `scripts/patch-apk.ps1` script was also generalized: it now raises *any* `targetSdkVersion` below 24 (regex `\d+` instead of hardcoded `16`), so it works for these games too.

---

## 2. Games patched

| Game | Version | Original `targetSdk` | Patched `targetSdk` | `minSdk` | Result |
|------|---------|---------------------|---------------------|----------|--------|
| Minecraft PE | 0.12.1.b9 | 21 | **24** | 17 | ✅ signed |
| Subway Surfers | 1.0.4 | 15 | **24** | 10 | ✅ signed |

Both are 32-bit (`armeabi-v7a`) builds, so they are compatible with 32-bit Wear OS watches.

---

## 3. Files (in `work/`, git-ignored)

| File | Purpose |
|------|---------|
| `work/minecraft-pe-0.12.1.apk` | Original MCPE APK |
| `work/subway-surfers-1.0.4-armv7.apk` | Original Subway Surfers APK |
| `work/apktool.jar` | Decompile/recompile tool |
| `work/uber-apk-signer.jar` | Signing tool |
| `work/decompiled-mcpe/` | MCPE decompiled (original values) |
| `work/decompiled-subway/` | Subway decompiled (original values) |
| `work/patch-mcpe/decompiled/` | MCPE decompiled with `targetSdkVersion: 24` |
| `work/patch-subway/decompiled/` | Subway decompiled with `targetSdkVersion: 24` |
| `work/patch-mcpe/minecraft-pe-0.12.1-patched-aligned-debugSigned.apk` | **MCPE installable APK** |
| `work/patch-subway/subway-surfers-1.0.4-armv7-patched-aligned-debugSigned.apk` | **Subway installable APK** |

> The `-patched.apk` files are the unsigned recompiles; the `-aligned-debugSigned.apk` files are the final installable ones.

---

## 4. Next steps

1. **Connect the watch** over ADB (see `05-install.md`).
2. **Install** each patched APK:
   ```powershell
   adb install -r work/patch-mcpe/minecraft-pe-0.12.1-patched-aligned-debugSigned.apk
   adb install -r work/patch-subway/subway-surfers-1.0.4-armv7-patched-aligned-debugSigned.apk
   ```
3. **Verify** the game launches and runs stable on the watch.
4. **Update docs** (`03-obtain-apk.md`, `04-patch-apk.md`, `05-install.md`, README) to include these games once verified.

---

## 5. Connectivity & considerations

- **Watch must be 32-bit** (`armeabi-v7a`). Confirm with `adb shell getprop ro.product.cpu.abi` → must return `armeabi-v7a`.
- **Debug signature:** these APKs are debug-signed. They will **not** accept Play Store updates on top; uninstall first if switching to a store build.
- **Permissions:** as old apps, some permissions (phone state, storage) may not activate, but core gameplay should work.
- **Screen:** both are landscape fullscreen apps; they render small on round watch screens but are playable.
- **Security:** download APKs only from trusted sources and verify integrity before installing.

---

**Related:** [Step 4 — Patch the targetSdkVersion](04-patch-apk.md) · [Step 5 — Install and verify](05-install.md) · [Troubleshooting](troubleshooting.md)