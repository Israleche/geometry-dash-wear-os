# Paso 4 — Parchear el targetSdkVersion con apktool

El APK 2.11 apunta a `targetSdkVersion 16`, que Android 16 rechaza. Hay que subirlo a **24** (el mínimo exigido) y firmar el APK de nuevo.

> **Por qué 24 y no más:** 24 es el mínimo que exige Android 16. Subir más cambia más comportamiento de la app (almacenamiento con ámbito, permisos runtime, etc.). Con 24 se minimizan los cambios y el gameplay funciona.

## 1. Decompilar el APK

```powershell
java -jar apktool.jar d -f -o decompiled Geometry_Dash_2.11.apk
```

## 2. Editar el targetSdkVersion

Abre `decompiled/apktool.yml` y cambia:

```yaml
sdkInfo:
  minSdkVersion: 14
  targetSdkVersion: 16   # <-- cambia a 24
```

Queda así:

```yaml
sdkInfo:
  minSdkVersion: 14
  targetSdkVersion: 24
```

## 3. Recompilar el APK

```powershell
java -jar apktool.jar b -o Geometry_Dash_2.11-patched.apk decompiled
```

## 4. Firmar el APK (v1 + v2 + v3)

Android 16 requiere firmas v2/v3. `uber-apk-signer` las genera automáticamente:

```powershell
java -jar uber-apk-signer.jar --apks Geometry_Dash_2.11-patched.apk
```

Esto genera `Geometry_Dash_2.11-patched-aligned-debugSigned.apk` (alineado y firmado).

> **Automatizado:** puedes usar el script [`scripts/patch-apk.ps1`](../scripts/patch-apk.ps1) que hace todos estos pasos.

---

**Siguiente:** [Paso 5 — Instalar y verificar](05-instalar.md)