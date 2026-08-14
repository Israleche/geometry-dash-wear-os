# Solución de problemas

## `INSTALL_FAILED_DEPRECATED_SDK_VERSION`

```
App package must target at least SDK version 24, but found 16
```

**Causa:** el APK apunta a un `targetSdkVersion` demasiado bajo para tu Android.

**Solución:** parchea el `targetSdkVersion` a 24 (Paso 4) y vuelve a firmar.

---

## `INSTALL_FAILED_NO_MATCHING_ABIS`

**Causa:** el APK no incluye librerías para la arquitectura de tu reloj (arm64 vs armeabi-v7a).

**Solución:** usa la versión **2.11** que incluye `lib/armeabi-v7a/`. Las versiones 2.2+ son solo arm64 y no corren en relojes 32-bit.

---

## `adb: device '...' not found` / `unauthorized`

**Causa:** el reloj no está conectado o no aceptó la depuración.

**Solución:**
- Conecta el reloj por USB y acepta el aviso **"¿Permitir depuración USB?"**.
- Verifica con `adb devices -l`.
- Si está `unauthorized`, revoca y vuelve a autorizar.

---

## El juego se abre y se cierra (crash)

**Causa:** posible incompatibilidad de permisos o de la app con Android moderno.

**Soluciones:**
- Revisa `adb logcat -d | Select-String "FATAL|AndroidRuntime"` para ver el error exacto.
- Prueba con `targetSdkVersion 24` (no más alto) para minimizar cambios de comportamiento.
- Asegúrate de que el APK esté firmado con v2/v3 (uber-apk-signer lo hace).

---

## No puedo actualizar el juego desde Play Store

**Causa:** el APK parcheado está firmado con una clave de debug, distinta a la firma oficial.

**Solución:** para actualizar, **desinstala** la versión parcheada y reinstala desde Play Store (perderás el progreso local).

---

## El juego se ve pequeño en la pantalla redonda

**Causa:** es una app landscape fullscreen diseñada para pantallas de teléfono.

**Solución:** es normal. El gameplay es jugable aunque la interfaz se vea pequeña.

---

## El APK descargado no abre como ZIP

**Causa:** descarga corrupta o truncada.

**Solución:** vuelve a descargar el APK y verifica su integridad (Paso 3) antes de continuar.