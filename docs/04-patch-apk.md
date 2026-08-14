# Step 4 — Patch the targetSdkVersion with apktool

The 2.11 APK targets `targetSdkVersion 16`, which Android 16 rejects. You need to raise it to **24** (the required minimum) and re-sign the APK.

> **Why 24 and not higher:** 24 is the minimum Android 16 requires. Raising it higher changes more app behavior (scoped storage, runtime permissions, etc.). With 24 the changes are minimized and gameplay works.

## 1. Decompile the APK

```powershell
java -jar apktool.jar d -f -o decompiled Geometry_Dash_2.11.apk
```

## 2. Edit the targetSdkVersion

Open `decompiled/apktool.yml` and change:

```yaml
sdkInfo:
  minSdkVersion: 14
  targetSdkVersion: 16   # <-- change to 24
```

So it becomes:

```yaml
sdkInfo:
  minSdkVersion: 14
  targetSdkVersion: 24
```

## 3. Recompile the APK

```powershell
java -jar apktool.jar b -o Geometry_Dash_2.11-patched.apk decompiled
```

## 4. Sign the APK (v1 + v2 + v3)

Android 16 requires v2/v3 signatures. `uber-apk-signer` generates them automatically:

```powershell
java -jar uber-apk-signer.jar --apks Geometry_Dash_2.11-patched.apk
```

This produces `Geometry_Dash_2.11-patched-aligned-debugSigned.apk` (aligned and signed).

> **Automated:** you can use the [`scripts/patch-apk.ps1`](../scripts/patch-apk.ps1) script that does all these steps.

---

**Next:** [Step 5 — Install and verify](05-install.md)