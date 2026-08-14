# Troubleshooting

> **Tested device:** this tutorial was verified and works on a **Galaxy Watch 5 Pro (SM-R920)** running Android 16. If you hit an issue on a different watch, open an issue with your model so we can track compatibility.

## `INSTALL_FAILED_DEPRECATED_SDK_VERSION`

```
App package must target at least SDK version 24, but found 16
```

**Cause:** the APK targets a `targetSdkVersion` too low for your Android.

**Fix:** patch the `targetSdkVersion` to 24 (Step 4) and re-sign.

---

## `INSTALL_FAILED_NO_MATCHING_ABIS`

**Cause:** the APK does not include libraries for your watch's architecture (arm64 vs armeabi-v7a).

**Fix:** use the **2.11** build that includes `lib/armeabi-v7a/`. The 2.2+ builds are arm64 only and won't run on 32-bit watches.

---

## `adb: device '...' not found` / `unauthorized`

**Cause:** the watch is not connected or did not accept debugging.

**Fix:**
- Connect the watch over USB and accept the **"Allow USB debugging?"** prompt.
- Verify with `adb devices -l`.
- If it's `unauthorized`, revoke and re-authorize.

---

## The game opens and closes (crash)

**Cause:** possible permission incompatibility or app incompatibility with modern Android.

**Fixes:**
- Check `adb logcat -d | Select-String "FATAL|AndroidRuntime"` for the exact error.
- Try `targetSdkVersion 24` (not higher) to minimize behavior changes.
- Make sure the APK is signed with v2/v3 (uber-apk-signer does this).

---

## I can't update the game from the Play Store

**Cause:** the patched APK is signed with a debug key, different from the official signature.

**Fix:** to update, **uninstall** the patched build and reinstall from the Play Store (you'll lose local progress).

---

## The game looks small on the round screen

**Cause:** it's a landscape fullscreen app designed for phone screens.

**Fix:** this is normal. The gameplay is playable even though the UI looks small.

---

## The downloaded APK won't open as a ZIP

**Cause:** corrupt or truncated download.

**Fix:** re-download the APK and verify its integrity (Step 3) before continuing.