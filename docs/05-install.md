# Step 5 — Install and verify

## Install the patched APK

```powershell
adb -s <serial> install -r Geometry_Dash_2.11-patched-aligned-debugSigned.apk
```

You should see `Success`.

> **Automated:** you can use the [`scripts/install-to-watch.ps1`](../scripts/install-to-watch.ps1) script.

## Verify the installation

```powershell
# 1. Confirm the package is installed
adb -s <serial> shell pm list packages | Select-String robtopx
# -> package:com.robtopx.geometryjump

# 2. Check version and SDK
adb -s <serial> shell dumpsys package com.robtopx.geometryjump | Select-String "versionName|targetSdk"
# -> versionName=2.110, targetSdk=24

# 3. Launch the game
adb -s <serial> shell am start -n com.robtopx.geometryjump/.GeometryJump

# 4. Confirm the process is alive (no crash)
adb -s <serial> shell ps -A | Select-String robtopx

# 5. Check for fatal errors
adb -s <serial> logcat -d | Select-String "FATAL|AndroidRuntime"
```

## Success criteria

- ✅ `pm list packages` shows `com.robtopx.geometryjump`
- ✅ `versionName=2.110`, `targetSdk=24`
- ✅ The process appears in `ps -A` (state `S` = running normally)
- ✅ No `FATAL` or `AndroidRuntime` in logcat

---

**Having trouble?** See [troubleshooting.md](troubleshooting.md).