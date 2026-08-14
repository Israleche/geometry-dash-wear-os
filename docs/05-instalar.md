# Paso 5 — Instalar y verificar

## Instalar el APK parcheado

```powershell
adb -s <serial> install -r Geometry_Dash_2.11-patched-aligned-debugSigned.apk
```

Deberías ver `Success`.

> **Automatizado:** puedes usar el script [`scripts/install-to-watch.ps1`](../scripts/install-to-watch.ps1).

## Verificar la instalación

```powershell
# 1. Confirmar que el paquete está instalado
adb -s <serial> shell pm list packages | Select-String robtopx
# -> package:com.robtopx.geometryjump

# 2. Ver versión y SDK
adb -s <serial> shell dumpsys package com.robtopx.geometryjump | Select-String "versionName|targetSdk"
# -> versionName=2.110, targetSdk=24

# 3. Lanzar el juego
adb -s <serial> shell am start -n com.robtopx.geometryjump/.GeometryJump

# 4. Confirmar que el proceso está vivo (no crashea)
adb -s <serial> shell ps -A | Select-String robtopx

# 5. Revisar que no haya errores fatales
adb -s <serial> logcat -d | Select-String "FATAL|AndroidRuntime"
```

## Criterios de éxito

- ✅ `pm list packages` muestra `com.robtopx.geometryjump`
- ✅ `versionName=2.110`, `targetSdk=24`
- ✅ El proceso aparece en `ps -A` (estado `S` = corriendo normalmente)
- ✅ Sin `FATAL` ni `AndroidRuntime` en logcat

---

**¿Problemas?** Consulta [troubleshooting.md](troubleshooting.md).