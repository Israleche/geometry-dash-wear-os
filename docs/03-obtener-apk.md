# Paso 3 — Obtener el APK 2.11 (versión 32-bit)

Necesitas la **versión 2.11** de Geometry Dash, que es la última que incluye librerías **`armeabi-v7a`** (32-bit).

> **Importante:** La versión completa (2.2+) ya no está disponible en espejos APK porque RobTop pidió retirarla. Este tutorial asume que **ya posees** Geometry Dash (comprado en Google Play o Steam).

## Opción A — Extraer desde tu teléfono (recomendada)

Si tienes Geometry Dash instalado en un teléfono Android, puedes extraer el APK. **Pero ojo:** los teléfonos modernos suelen tener la versión 2.2+ (solo arm64), que **no sirve** para el reloj 32-bit. Solo sirve si tu teléfono tiene la 2.11 o una versión universal.

```powershell
# Localizar el APK
adb -s <phone> shell pm path com.robtopx.geometryjump

# Extraer (puede ser un split APK: base + splits)
adb -s <phone> pull <ruta>/base.apk .
```

## Opción B — Descargar de un mirror

Descarga el APK **2.11** (84.7 MB) desde un mirror de confianza. Busca específicamente la versión **2.11** que incluya `armeabi-v7a`.

> ⚠️ **Advertencia de seguridad:** algunos mirrors marcan estos archivos como sospechosos. **Verifica siempre** el APK descargado (Paso siguiente) antes de instalarlo.

## Verificar el APK descargado

Antes de continuar, confirma que el APK es válido y compatible:

```powershell
# 1. Integridad ZIP (debe abrir sin errores)
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead("Geometry_Dash_2.11.apk")
Write-Output "Entradas: $($zip.Entries.Count)"

# 2. ABI (debe incluir lib/armeabi-v7a/)
$zip.Entries | Where-Object { $_.FullName -like "lib/*" } | ForEach-Object { $_.FullName }
$zip.Dispose()

# 3. Escaneo antivirus (Windows Defender)
Start-MpScan -ScanType CustomScan -ScanPath "Geometry_Dash_2.11.apk"
```

**Criterios de aceptación:**
- ✅ ZIP se abre sin errores (no truncado)
- ✅ Incluye `lib/armeabi-v7a/libcocos2dcpp.so` y `libfmod.so`
- ✅ Escaneo antivirus sin amenazas

---

**Siguiente:** [Paso 4 — Parchear el targetSdkVersion](04-parchear-apk.md)