<#
.SYNOPSIS
    Instala un APK en un reloj Wear OS por ADB y verifica que corra.

.DESCRIPTION
    Instala el APK en el dispositivo ADB especificado, lanza la app y verifica
    que el proceso esté vivo y sin crashes.

.PARAMETER ApkPath
    Ruta al APK firmado (ej. Geometry_Dash_2.11-patched-aligned-debugSigned.apk).

.PARAMETER Serial
    Serial del dispositivo ADB (reloj). Si se omite, usa el unico dispositivo conectado.

.PARAMETER Package
    Nombre del paquete a verificar. Por defecto: com.robtopx.geometryjump.

.PARAMETER Activity
    Actividad principal a lanzar. Por defecto: com.robtopx.geometryjump/.GeometryJump.

.EXAMPLE
    .\install-to-watch.ps1 -ApkPath .\Geometry_Dash_2.11-patched-aligned-debugSigned.apk
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ })]
    [string]$ApkPath,

    [string]$Serial = "",
    [string]$Package = "com.robtopx.geometryjump",
    [string]$Activity = "com.robtopx.geometryjump/.GeometryJump"
)

$ErrorActionPreference = "Stop"

function Get-Adb {
    $cmd = Get-Command adb -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    throw "adb no encontrado. Descarga platform-tools desde https://developer.android.com/tools/releases/platform-tools"
}

function Get-TargetSerial {
    param([string]$Serial, [string]$Adb)
    if (-not [string]::IsNullOrEmpty($Serial)) { return $Serial }
    $devices = & $Adb devices | Select-String -Pattern "device$"
    if ($devices.Count -eq 0) { throw "No hay dispositivos ADB conectados." }
    if ($devices.Count -gt 1) { throw "Hay varios dispositivos. Especifica -Serial." }
    return ($devices[0] -split "\s+")[0]
}

try {
    $adb = Get-Adb
    $target = Get-TargetSerial -Serial $Serial -Adb $adb

    Write-Host "==> Instalando en $target ..."
    & $adb -s $target install -r $ApkPath
    if ($LASTEXITCODE -ne 0) { throw "Fallo la instalacion." }

    Write-Host "==> Verificando paquete..."
    $pkg = & $adb -s $target shell pm list packages | Select-String $Package
    if (-not $pkg) { throw "El paquete $Package no esta instalado." }
    Write-Host "OK: $pkg"

    Write-Host "==> Lanzando app..."
    & $adb -s $target shell am start -n $Activity
    Start-Sleep -Seconds 8

    Write-Host "==> Verificando proceso..."
    $proc = & $adb -s $target shell ps -A | Select-String $Package
    if (-not $proc) { throw "El proceso no esta corriendo (posible crash)." }
    Write-Host "OK: proceso vivo -> $proc"

    Write-Host "==> Revisando errores fatales..."
    $fatal = & $adb -s $target logcat -d | Select-String "FATAL|AndroidRuntime"
    if ($fatal) {
        Write-Warning "Se encontraron errores en logcat:"
        $fatal | Select-Object -Last 10
    }
    else {
        Write-Host "OK: sin errores fatales."
    }

    Write-Host ""
    Write-Host "Instalacion completada y verificada."
}
catch {
    Write-Error $_
    exit 1
}