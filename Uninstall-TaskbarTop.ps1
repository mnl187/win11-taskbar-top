#Requires -Version 5.1
<#
.SYNOPSIS
    Reverts the taskbar to the bottom of the screen.

.DESCRIPTION
    Disabling (or uninstalling) the "Taskbar on top for Windows 11" mod in
    Windhawk immediately returns the taskbar to the bottom. This script opens
    Windhawk so you can toggle the mod off, and can optionally remove Windhawk
    entirely.

.PARAMETER RemoveWindhawk
    Uninstall Windhawk completely via winget after reverting.

.EXAMPLE
    .\Uninstall-TaskbarTop.ps1

.EXAMPLE
    .\Uninstall-TaskbarTop.ps1 -RemoveWindhawk
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [switch]$RemoveWindhawk
)

$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot 'lib\Common.psm1') -Force

Invoke-SelfElevate -ScriptPath $PSCommandPath -BoundParameters $PSBoundParameters

if (-not (Test-WindhawkInstalled)) {
    Write-Warn 'Windhawk is not installed - nothing to revert.'
    return
}

Write-Step 'Opening Windhawk so you can disable the mod...'
$exe = Get-WindhawkExePath
if ($PSCmdlet.ShouldProcess('Windhawk', 'launch')) {
    Start-Process $exe
}
Write-Info 'Toggle off (or uninstall) "Taskbar on top for Windows 11".'
Write-Info 'The taskbar returns to the bottom immediately.'

if ($RemoveWindhawk) {
    Write-Step 'Uninstalling Windhawk (silent)...'
    if ($PSCmdlet.ShouldProcess('Windhawk', 'winget uninstall')) {
        winget uninstall -e --id (Get-WindhawkWingetId) --silent
        if ($LASTEXITCODE -ne 0) {
            Write-Warn "winget uninstall returned exit code $LASTEXITCODE."
        }
    }
}
