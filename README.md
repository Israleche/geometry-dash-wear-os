# Geometry Dash en Galaxy Watch 5 Pro (Wear OS 32-bit)

Guía completa, verificada y lista para el público, para instalar **Geometry Dash (versión completa)** en un **Galaxy Watch 5 Pro (SM-R920)** u otros relojes Wear OS de 32 bits.

> **Estado:** ✅ Verificado el 2026-08-14 en un Galaxy Watch 5 Pro (SM-R920) con Android 16. El juego corre estable.

---

## ¿Por qué es necesario este tutorial?

El Galaxy Watch 5 Pro tiene una limitación técnica doble que impide instalar Geometry Dash de forma normal:

1. **Es un reloj solo de 32 bits** (`armeabi-v7a`). Las versiones modernas de Geometry Dash (2.2+) se compilan **solo para arm64**, así que no pueden ejecutarse.
2. **Corre Android 16** (SDK 36), que exige que las apps apunten a `targetSdkVersion >= 24`. La última versión de 32 bits (2.1/2.11) apunta a SDK 16, demasiado antigua.

La solución es **parchear el `targetSdkVersion`** de la versión 2.11 (la última compatible con 32 bits) y firmarla de nuevo. Este tutorial te guía paso a paso.

---

## Requisitos previos

| Requisito | Detalle |
|-----------|---------|
| Reloj | Galaxy Watch 5 Pro (SM-R920) u otro Wear OS 32-bit |
| PC | Windows con PowerShell 7+ |
| ADB | Platform-tools de Android |
| Java | JDK 17+ (para apktool) |
| Herramientas | apktool + uber-apk-signer (se descargan en el tutorial) |
| APK | Geometry Dash 2.11 (32-bit) — ver [docs/03-obtener-apk.md](docs/03-obtener-apk.md) |

> **Nota legal:** Este tutorial es para instalar una copia de Geometry Dash que **ya posees** (comprada en Google Play/Steam) en un dispositivo adicional. No promueve la piratería.

---

## Guía rápida (resumen)

1. **Diagnostica tu reloj** — confirma que es 32-bit → [docs/02-diagnosticar-reloj.md](docs/02-diagnosticar-reloj.md)
2. **Obtén el APK 2.11** (32-bit) → [docs/03-obtener-apk.md](docs/03-obtener-apk.md)
3. **Parchea el targetSdkVersion** con apktool → [docs/04-parchear-apk.md](docs/04-parchear-apk.md)
4. **Instala en el reloj** por ADB → [docs/05-instalar.md](docs/05-instalar.md)

O usa los scripts automatizados en [`scripts/`](scripts/).

---

## Guía detallada

| Paso | Documento |
|------|-----------|
| 1. Requisitos y herramientas | [docs/01-prerequisitos.md](docs/01-prerequisitos.md) |
| 2. Diagnosticar el reloj (ABI/SDK) | [docs/02-diagnosticar-reloj.md](docs/02-diagnosticar-reloj.md) |
| 3. Obtener el APK 2.11 | [docs/03-obtener-apk.md](docs/03-obtener-apk.md) |
| 4. Parchear el targetSdkVersion | [docs/04-parchear-apk.md](docs/04-parchear-apk.md) |
| 5. Instalar y verificar | [docs/05-instalar.md](docs/05-instalar.md) |
| Solución de problemas | [docs/troubleshooting.md](docs/troubleshooting.md) |

---

## Scripts automatizados

| Script | Función |
|--------|---------|
| [`scripts/patch-apk.ps1`](scripts/patch-apk.ps1) | Parchea el targetSdkVersion de un APK y lo firma |
| [`scripts/install-to-watch.ps1`](scripts/install-to-watch.ps1) | Instala el APK en el reloj y verifica |

---

## Limitaciones y advertencias

- **Firma debug:** el APK parcheado se firma con una clave de debug. **No aceptará actualizaciones del Play Store encima** (habría que desinstalar primero).
- **Seguridad:** descarga el APK solo de fuentes que confíes y **verifícalo siempre** (integridad ZIP + antivirus) antes de instalarlo.
- **Permisos:** al ser una app antigua, algunos permisos (estado del teléfono) pueden no activarse, pero el gameplay central funciona.
- **Pantalla redonda:** es una app landscape fullscreen; se ve pequeña en la pantalla redonda del reloj pero es jugable.

---

## Licencia

Este tutorial es de dominio público bajo la [licencia MIT](LICENSE). El juego Geometry Dash es propiedad de **RobTop Games**.

---

*Generado y verificado con ❤️ — 2026-08-14*