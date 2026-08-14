<#
.SYNOPSIS
    Installs an APK on a Wear OS watch over ADB and verifies it runs.

.DESCRIPTION
    Installs the APK on the specified ADB device, launches the app, and
    verifies the process is alive and free of crashes.

.PARAMETER ApkPath
    Path to the signed APK (e.g. Geometry_Dash_2.11-patched-aligned-debugSigned.apk).

.PARAMETER Serial
    ADB device serial (the watch). If omitted, uses the only connected device.

.PARAMETER Package
    Package name to verify. Defaults to com.robtopx.geometryjump.

.PARAMETER Activity
    Main activity to launch. Defaults to com.robtopx.geometryjump/.GeometryJump.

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
    throw "adb not found. Download platform-tools from https://developer.android.com/tools/releases/platform-tools"
}

function Get-TargetSerial {
    param([string]$Serial, [string]$Adb)
    if (-not [string]::IsNullOrEmpty($Serial)) { return $Serial }
    $devices = & $Adb devices | Select-String -Pattern "device$"
    if ($devices.Count -eq 0) { throw "No ADB devices connected." }
    if ($devices.Count -gt 1) { throw "Multiple devices found. Specify -Serial." }
    return ($devices[0] -split "\s+")[0]
}

try {
    $adb = Get-Adb
    $target = Get-TargetSerial -Serial $Serial -Adb $adb

    Write-Host "==> Installing on $target ..."
    & $adb -s $target install -r $ApkPath
    if ($LASTEXITCODE -ne 0) { throw "Installation failed." }

    Write-Host "==> Verifying package..."
    $pkg = & $adb -s $target shell pm list packages | Select-String $Package
    if (-not $pkg) { throw "The package $Package is not installed." }
    Write-Host "OK: $pkg"

    Write-Host "==> Launching app..."
    & $adb -s $target shell am start -n $Activity
    Start-Sleep -Seconds 8

    Write-Host "==> Verifying process..."
    $proc = & $adb -s $target shell ps -A | Select-String $Package
    if (-not $proc) { throw "The process is not running (possible crash)." }
    Write-Host "OK: process alive -> $proc"

    Write-Host "==> Checking for fatal errors..."
    $fatal = & $adb -s $target logcat -d | Select-String "FATAL|AndroidRuntime"
    if ($fatal) {
        Write-Warning "Errors found in logcat:"
        $fatal | Select-Object -Last 10
    }
    else {
        Write-Host "OK: no fatal errors."
    }

    Write-Host ""
    Write-Host "Installation completed and verified."
}
catch {
    Write-Error $_
    exit 1
}