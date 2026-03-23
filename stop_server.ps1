$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$pidFile = Join-Path $root ".flask.pid"

if (-not (Test-Path $pidFile)) {
    Write-Output "No PID file found. Server is not tracked as running."
    exit 0
}

$pidValue = (Get-Content $pidFile -Raw).Trim()
if (-not $pidValue) {
    Remove-Item $pidFile -Force
    Write-Output "PID file was empty and has been removed."
    exit 0
}

$process = Get-Process -Id $pidValue -ErrorAction SilentlyContinue
if ($process) {
    Stop-Process -Id $pidValue
    Write-Output "Stopped server process $pidValue"
} else {
    Write-Output "Process $pidValue was not running."
}

Remove-Item $pidFile -Force
