#Requires -Version 5.1
<#
.SYNOPSIS
    Moves the Windows 11 taskbar to the top of the screen via the free,
    open-source Windhawk engine and its "Taskbar on top for Windows 11" mod.

.DESCRIPTION
    Windows 11 (24H2 and similar) no longer supports a top-aligned taskbar
    through the registry. This script silently installs Windhawk (winget) and
    opens it on the mod page so you can install the mod with a single click.

.PARAMETER SkipWindhawkInstall
    Skip the winget install step (use when Windhawk is already present).

.EXAMPLE
    .\Install-TaskbarTop.ps1
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$SkipWindhawkInstall
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'lib\Common.psm1') -Force

Invoke-SelfElevate -ScriptPath $PSCommandPath -BoundParameters $PSBoundParameters

Write-Step 'Checking requirements...'
if (-not (Test-IsWindows11))   { throw 'Windows 11 is required.' }
if (-not (Test-WingetAvailable)) { throw 'winget is required.' }

if (-not $SkipWindhawkInstall -and -not (Test-WindhawkInstalled)) {
    Write-Step 'Installing Windhawk (silent)...'
    if ($PSCmdlet.ShouldProcess('Windhawk', 'winget install')) {
        winget install -e --id (Get-WindhawkWingetId) `
            --silent --accept-package-agreements --accept-source-agreements
        if ($LASTEXITCODE -ne 0) {
            throw "winget install failed with exit code $LASTEXITCODE."
        }
    }
} else {
    Write-Info 'Windhawk already present - skipping install.'
}

Write-Step 'Opening Windhawk on the mod page...'
$exe = Get-WindhawkExePath
if ($PSCmdlet.ShouldProcess('Windhawk', 'launch')) {
    if (Test-Path $exe) { Start-Process $exe }
    Start-Process (Get-ModUrl)
}

Write-Host ''
Write-Step 'Almost done - one click needed:'
Write-Info  'In Windhawk, on the "Taskbar on top for Windows 11" mod page, click Install.'
Write-Info  'The taskbar jumps to the top within a few seconds. No reboot required.'
Write-Info  'To revert, run: .\Uninstall-TaskbarTop.ps1'
