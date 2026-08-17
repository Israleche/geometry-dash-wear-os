<#
.SYNOPSIS
    Patches the targetSdkVersion of an old APK (16 -> 24) and signs it so it
    can be installed on modern Android (SDK 36 / Android 16).

.DESCRIPTION
    Decompiles the APK with apktool, raises targetSdkVersion to 24 (the
    minimum required by Android 16 / SDK 36) in apktool.yml, recompiles,
    and signs with uber-apk-signer (v1+v2+v3). Produces an APK ready to
    install on 32-bit Wear OS watches. Works for any original
    targetSdkVersion below 24 (e.g. 15, 16, 21).

.PARAMETER ApkPath
    Path to the original APK (e.g. Geometry_Dash_2.11.apk).

.PARAMETER ApktoolJar
    Path to the apktool jar. Defaults to apktool.jar in the current directory.

.PARAMETER UberApkSignerJar
    Path to the uber-apk-signer jar. Defaults to uber-apk-signer.jar in the current directory.

.PARAMETER WorkDir
    Temporary working directory. Defaults to: <ApkDir>/gd_patch.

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
        throw "Java not found. Install JDK 17+ from https://adoptium.net/"
    }
}

function Assert-File {
    param([string]$Path, [string]$Name)
    if (-not (Test-Path -LiteralPath $Path)) {
        throw "$Name not found at: $Path"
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

    Write-Host "==> Decompiling APK..."
    java -jar $ApktoolJar d -f -o $decompiled $apk.FullName

    Write-Host "==> Raising targetSdkVersion to 24..."
    $yml = Join-Path $decompiled "apktool.yml"
    $content = Get-Content -LiteralPath $yml -Raw
    $content = $content -replace "targetSdkVersion:\s*\d+", "targetSdkVersion: 24"
    Set-Content -LiteralPath $yml -Value $content -Encoding UTF8

    Write-Host "==> Recompiling APK..."
    java -jar $ApktoolJar b -o $patched $decompiled

    Write-Host "==> Signing APK (v1+v2+v3)..."
    java -jar $UberApkSignerJar --apks $patched

    $signed = Get-ChildItem -Path $WorkDir -Filter "*aligned-debugSigned.apk" | Select-Object -First 1
    if (-not $signed) {
        throw "The signed APK was not generated."
    }

    Write-Host ""
    Write-Host "Signed APK ready: $($signed.FullName)"
    Write-Host "Size: $([math]::Round($signed.Length / 1MB, 2)) MB"
    Write-Host ""
    Write-Host "Install with: adb -s <serial> install -r `"$($signed.FullName)`""
}
catch {
    Write-Error $_
    exit 1
}