# Step 1 — Prerequisites and tools

Before you start, make sure you have everything you need.

## Hardware

- **Watch:** any 32-bit Wear OS watch (e.g. Galaxy Watch 5 Pro, Galaxy Watch 4/5, older TicWatch models).
- **PC:** Windows with PowerShell 7+ (also works on Linux/macOS by adapting the commands).
- **USB cable** (or wireless ADB) to connect the watch to your PC.

## Software

| Tool | Purpose | How to get it |
|------|---------|---------------|
| **ADB (platform-tools)** | Talk to the watch | [developer.android.com/tools/releases/platform-tools](https://developer.android.com/tools/releases/platform-tools) |
| **Java JDK 17+** | Run apktool | [adoptium.net](https://adoptium.net/) (Temurin) |
| **apktool** | Decompile/recompile the APK | [github.com/iBotPeaches/Apktool/releases](https://github.com/iBotPeaches/Apktool/releases) |
| **uber-apk-signer** | Sign the patched APK | [github.com/patrickfav/uber-apk-signer/releases](https://github.com/patrickfav/uber-apk-signer/releases) |

## Enable USB debugging on the watch

1. On the watch: **Settings → About watch →** tap **"Build number"** 7 times (enables Developer options).
2. **Settings → Developer options →** enable **"USB debugging"** (and **"Wireless debugging"** if connecting over WiFi).
3. Connect the watch to your PC over USB and accept the **"Allow USB debugging?"** prompt on the watch.

## Verify ADB sees the watch

```powershell
adb devices -l
```

You should see your watch listed as `device`. If it shows as `unauthorized`, accept the prompt on the watch and retry.

---

**Next:** [Step 2 — Diagnose the watch](02-diagnose-watch.md)