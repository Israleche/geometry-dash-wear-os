# Step 2 — Diagnose the watch (ABI and SDK)

Before downloading anything, confirm your watch is **32-bit only**. This determines which Geometry Dash version you need. This tutorial was tested and works on a **Galaxy Watch 5 Pro (SM-R920)**, but the same steps apply to any 32-bit Wear OS watch.

## Diagnostic commands

```powershell
# Supported ABIs (must be armeabi-v7a, NO arm64)
adb -s <serial> shell getprop ro.product.cpu.abilist

# 64-bit list (must be EMPTY => 32-bit watch)
adb -s <serial> shell getprop ro.product.cpu.abilist64

# Kernel (armv8l = 32-bit userspace)
adb -s <serial> shell uname -m

# Model and Android version
adb -s <serial> shell getprop ro.product.model
adb -s <serial> shell getprop ro.build.version.release
adb -s <serial> shell getprop ro.build.version.sdk
```

## Interpretation

| Expected value | Meaning |
|----------------|---------|
| `ro.product.cpu.abilist` = `armeabi-v7a,armeabi` | Watch is **32-bit only** |
| `ro.product.cpu.abilist64` = *(empty)* | Does **not** support arm64 |
| `uname -m` = `armv8l` | 32-bit kernel |
| `ro.build.version.sdk` = `36` (Android 16) | Requires `targetSdkVersion >= 24` |

## Why it matters

- **Geometry Dash 2.2+** builds are **arm64 only** → they **won't run** on a 32-bit watch.
- **2.1/2.11** builds are 32-bit but target `targetSdkVersion 16` → **rejected** by Android 16.

That's why you need **2.11** and **patch its targetSdkVersion** (Step 4).

---

**Next:** [Step 3 — Obtain the APK 2.11](03-obtain-apk.md)