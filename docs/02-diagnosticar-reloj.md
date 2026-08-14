# Paso 2 — Diagnosticar el reloj (ABI y SDK)

Antes de descargar nada, confirma que tu reloj es **solo de 32 bits**. Esto determina qué versión de Geometry Dash necesitas.

## Comandos de diagnóstico

```powershell
# ABI soportadas (debe ser armeabi-v7a, SIN arm64)
adb -s <serial> shell getprop ro.product.cpu.abilist

# Lista 64-bit (debe estar VACIA => reloj 32-bit)
adb -s <serial> shell getprop ro.product.cpu.abilist64

# Kernel (armv8l = 32-bit userspace)
adb -s <serial> shell uname -m

# Modelo y versión de Android
adb -s <serial> shell getprop ro.product.model
adb -s <serial> shell getprop ro.build.version.release
adb -s <serial> shell getprop ro.build.version.sdk
```

## Interpretación

| Valor esperado | Significado |
|----------------|-------------|
| `ro.product.cpu.abilist` = `armeabi-v7a,armeabi` | Reloj **32-bit only** |
| `ro.product.cpu.abilist64` = *(vacío)* | **No** soporta arm64 |
| `uname -m` = `armv8l` | Kernel 32-bit |
| `ro.build.version.sdk` = `36` (Android 16) | Exige `targetSdkVersion >= 24` |

## Por qué importa

- **Versiones 2.2+** de Geometry Dash se compilan **solo para arm64** → **no corren** en un reloj 32-bit.
- **Versiones 2.1/2.11** son 32-bit pero apuntan a `targetSdkVersion 16` → **rechazadas** por Android 16.

Por eso necesitas la **2.11** y **parchear su targetSdkVersion** (Paso 4).

---

**Siguiente:** [Paso 3 — Obtener el APK 2.11](03-obtener-apk.md)