# Step 3 — Obtain the APK 2.11 (32-bit build)

You need the **2.11** build of Geometry Dash, which is the last one that ships **`armeabi-v7a`** (32-bit) libraries.

> **Important:** The full version (2.2+) is no longer available on APK mirrors because RobTop requested its removal. This tutorial assumes you **already own** Geometry Dash (bought on Google Play or Steam).

## Option A — Extract from your phone (recommended)

If you have Geometry Dash installed on an Android phone, you can extract the APK. **But beware:** modern phones usually have the 2.2+ build (arm64 only), which **won't work** on a 32-bit watch. It only helps if your phone has 2.11 or a universal build.

```powershell
# Locate the APK
adb -s <phone> shell pm path com.robtopx.geometryjump

# Extract (may be a split APK: base + splits)
adb -s <phone> pull <path>/base.apk .
```

## Option B — Download from a mirror

Download the **2.11** APK (84.7 MB) from a trusted mirror. Look specifically for the **2.11** build that includes `armeabi-v7a`.

> ⚠️ **Security warning:** some mirrors flag these files as suspicious. **Always verify** the downloaded APK (next step) before installing it.

## Verify the downloaded APK

Before continuing, confirm the APK is valid and compatible:

```powershell
# 1. ZIP integrity (must open without errors)
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead("Geometry_Dash_2.11.apk")
Write-Output "Entries: $($zip.Entries.Count)"

# 2. ABI (must include lib/armeabi-v7a/)
$zip.Entries | Where-Object { $_.FullName -like "lib/*" } | ForEach-Object { $_.FullName }
$zip.Dispose()

# 3. Antivirus scan (Windows Defender)
Start-MpScan -ScanType CustomScan -ScanPath "Geometry_Dash_2.11.apk"
```

**Acceptance criteria:**
- ✅ ZIP opens without errors (not truncated)
- ✅ Includes `lib/armeabi-v7a/libcocos2dcpp.so` and `libfmod.so`
- ✅ Antivirus scan reports no threats

---

**Next:** [Step 4 — Patch the targetSdkVersion](04-patch-apk.md)