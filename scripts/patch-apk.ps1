<#
.SYNOPSIS
    Parchea el targetSdkVersion de un APK antiguo (16 -> 24) y lo firma para
    poder instalarlo en Android moderno (SDK 36 / Android 16).

.DESCRIPTION
    Decompila el APK con apktool, cambia targetSdkVersion a 24 en apktool.yml,
    recompila y firma con uber-apk-signer (v1+v2+v3). Genera un APK listo para
    instalar en relojes Wear OS 32-bit.

.PARAMETER ApkPath
    Ruta al APK original (ej. Geometry_Dash_2.11.apk).

.PARAMETER ApktoolJar
    Ruta al jar de apktool. Por defecto busca apktool.jar en el directorio actual.

.PARAMETER UberApkSignerJar
    Ruta al jar de uber-apk-signer. Por defecto busca uber-apk-signer.jar en el directorio actual.

.PARAMETER WorkDir
    Directorio de trabajo temporal. Por defecto: <ApkDir>/gd_patch.

.EXAMPLE
    .\patch-apk.ps1 -ApkPath .\Geometry_Dash_2.11.apk
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateScript({ Test-Path -LiteralPath $_ })]
    [string]$ApkPath,

    [string]$ApktoolJar = (Join-Path (Get-Location) "apktool.jar"),
    [string]$UberApkSignerJar = (Join-Path (Get-Location) "uber-apk-signer.jar"),
    [string]$WorkDir = ""
)

$ErrorActionPreference = "Stop"

function Assert-Java {
    try {
        $null = java -version 2>&1
    }
    catch {
        throw "Java no encontrado. Instala JDK 17+ desde https://adoptium.net/"
    }
}

function Assert-File {
    param([string]$Path, [string]$Name)
    if (-not (Test-Path -LiteralPath $Path)) {
        throw "$Name no encontrado en: $Path"
    }
}

try {
    Assert-Java
    Assert-File -Path $ApktoolJar -Name "apktool.jar"
    Assert-File -Path $UberApkSignerJar -Name "uber-apk-signer.jar"

    $apk = Get-Item -LiteralPath $ApkPath
    if ([string]::IsNullOrEmpty($WorkDir)) {
        $WorkDir = Join-Path $apk.DirectoryName "gd_patch"
    }
    $decompiled = Join-Path $WorkDir "decompiled"
    $patched = Join-Path $WorkDir ($apk.BaseName + "-patched.apk")

    New-Item -ItemType Directory -Force -Path $WorkDir | Out-Null

    Write-Host "==> Decompilando APK..."
    java -jar $ApktoolJar d -f -o $decompiled $apk.FullName

    Write-Host "==> Editando targetSdkVersion 16 -> 24..."
    $yml = Join-Path $decompiled "apktool.yml"
    $content = Get-Content -LiteralPath $yml -Raw
    $content = $content -replace "targetSdkVersion:\s*16", "targetSdkVersion: 24"
    Set-Content -LiteralPath $yml -Value $content -Encoding UTF8

    Write-Host "==> Recompilando APK..."
    java -jar $ApktoolJar b -o $patched $decompiled

    Write-Host "==> Firmando APK (v1+v2+v3)..."
    java -jar $UberApkSignerJar --apks $patched

    $signed = Get-ChildItem -Path $WorkDir -Filter "*aligned-debugSigned.apk" | Select-Object -First 1
    if (-not $signed) {
        throw "No se genero el APK firmado."
    }

    Write-Host ""
    Write-Host "APK firmado listo: $($signed.FullName)"
    Write-Host "Tamano: $([math]::Round($signed.Length / 1MB, 2)) MB"
    Write-Host ""
    Write-Host "Instala con: adb -s <serial> install -r `"$($signed.FullName)`""
}
catch {
    Write-Error $_
    exit 1
}