# Paso 1 — Requisitos y herramientas

Antes de empezar, asegúrate de tener todo lo necesario.

## Hardware

- **Reloj:** Galaxy Watch 5 Pro (SM-R920) u otro reloj Wear OS de 32 bits.
- **PC:** Windows con PowerShell 7+ (también funciona en Linux/macOS adaptando los comandos).
- **Cable USB** (o ADB inalámbrico) para conectar el reloj al PC.

## Software

| Herramienta | Para qué | Cómo obtenerla |
|-------------|----------|----------------|
| **ADB (platform-tools)** | Comunicarte con el reloj | [developer.android.com/tools/releases/platform-tools](https://developer.android.com/tools/releases/platform-tools) |
| **Java JDK 17+** | Ejecutar apktool | [adoptium.net](https://adoptium.net/) (Temurin) |
| **apktool** | Decompilar/recompilar el APK | [github.com/iBotPeaches/Apktool/releases](https://github.com/iBotPeaches/Apktool/releases) |
| **uber-apk-signer** | Firmar el APK parcheado | [github.com/patrickfav/uber-apk-signer/releases](https://github.com/patrickfav/uber-apk-signer/releases) |

## Activar depuración USB en el reloj

1. En el reloj: **Ajustes → Acerca del reloj →** toca **"Número de compilación"** 7 veces (activa Opciones de desarrollador).
2. **Ajustes → Opciones de desarrollador →** activa **"Depuración USB"** (y **"ADB inalámbrico"** si vas a conectar por WiFi).
3. Conecta el reloj al PC por USB y acepta el aviso **"¿Permitir depuración USB?"** en el reloj.

## Verificar que ADB ve el reloj

```powershell
adb devices -l
```

Deberías ver tu reloj listado como `device`. Si aparece como `unauthorized`, acepta el aviso en el reloj y reintenta.

---

**Siguiente:** [Paso 2 — Diagnosticar el reloj](02-diagnosticar-reloj.md)