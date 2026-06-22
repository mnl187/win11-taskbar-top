# Common.psm1 - shared helpers for the win11-taskbar-top scripts.
# Logging, environment checks and self-elevation. No side effects on import.

$script:WindhawkWingetId = 'RamenSoftware.Windhawk'
$script:WindhawkExePath  = Join-Path $env:ProgramFiles 'Windhawk\windhawk.exe'
$script:ModUrl           = 'https://windhawk.net/mods/taskbar-on-top'

function Write-Step {
    param([Parameter(Mandatory)][string]$Message)
    Write-Host "==> $Message" -ForegroundColor Cyan
}

function Write-Info {
    param([Parameter(Mandatory)][string]$Message)
    Write-Host "    $Message" -ForegroundColor Gray
}

function Write-Warn {
    param([Parameter(Mandatory)][string]$Message)
    Write-Host "[!] $Message" -ForegroundColor Yellow
}

function Get-WindowsBuildNumber {
    [int](Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion').CurrentBuildNumber
}

# Windows 11 is build 22000+. The taskbar-on-top mod targets 22H2 (22621) and
# above, so warn for older builds where it is untested.
function Test-IsWindows11 {
    $build = Get-WindowsBuildNumber
    if ($build -lt 22000) {
        Write-Warn "Detected Windows build $build - this is not Windows 11. The mod will not work here."
        return $false
    }
    if ($build -lt 22621) {
        Write-Warn "Build $build is pre-22H2. The 'Taskbar on top' mod targets 22H2+ and may not work."
    }
    return $true
}

function Test-WingetAvailable {
    if (Get-Command winget -ErrorAction SilentlyContinue) { return $true }
    Write-Warn "winget (App Installer) was not found. Install it from the Microsoft Store, then re-run."
    return $false
}

function Test-IsAdmin {
    $identity  = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = [Security.Principal.WindowsPrincipal]$identity
    $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

# Re-launch the calling script elevated, forwarding its bound parameters, then
# exit the current (non-elevated) process. Returns only if already elevated.
function Invoke-SelfElevate {
    param(
        [Parameter(Mandatory)][string]$ScriptPath,
        [hashtable]$BoundParameters = @{}
    )
    if (Test-IsAdmin) { return }

    Write-Step 'Administrator rights are required - requesting elevation...'
    $argList = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$ScriptPath`"")
    foreach ($key in $BoundParameters.Keys) {
        $value = $BoundParameters[$key]
        if ($value -is [switch] -or $value -is [bool]) {
            if ($value) { $argList += "-$key" }
        } else {
            $argList += "-$key"
            $argList += "`"$value`""
        }
    }
    Start-Process -FilePath 'powershell.exe' -Verb RunAs -ArgumentList $argList
    exit 0
}

function Test-WindhawkInstalled {
    Test-Path $script:WindhawkExePath
}

function Get-WindhawkExePath { $script:WindhawkExePath }
function Get-WindhawkWingetId { $script:WindhawkWingetId }
function Get-ModUrl { $script:ModUrl }

Export-ModuleMember -Function `
    Write-Step, Write-Info, Write-Warn, `
    Get-WindowsBuildNumber, Test-IsWindows11, Test-WingetAvailable, `
    Test-IsAdmin, Invoke-SelfElevate, Test-WindhawkInstalled, `
    Get-WindhawkExePath, Get-WindhawkWingetId, Get-ModUrl
