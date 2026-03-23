$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectDir = Join-Path $root "expense-tracker"
$python = Join-Path $projectDir "venv\Scripts\python.exe"
$app = Join-Path $projectDir "app.py"
$pidFile = Join-Path $root ".flask.pid"
$outLog = Join-Path $projectDir "flask.out.log"
$errLog = Join-Path $projectDir "flask.err.log"

if (-not (Test-Path $python)) {
    throw "Virtual environment python not found: $python"
}

if (-not (Test-Path $app)) {
    throw "Flask app not found: $app"
}

if (Test-Path $pidFile) {
    $existingPid = (Get-Content $pidFile -Raw).Trim()
    if ($existingPid) {
        $existingProcess = Get-Process -Id $existingPid -ErrorAction SilentlyContinue
        if ($existingProcess) {
            Write-Output "Server already running at http://127.0.0.1:5001 (PID $existingPid)"
            exit 0
        }
    }
}

$process = Start-Process `
    -FilePath $python `
    -ArgumentList @("app.py") `
    -WorkingDirectory $projectDir `
    -RedirectStandardOutput $outLog `
    -RedirectStandardError $errLog `
    -WindowStyle Hidden `
    -PassThru

$process.Id | Set-Content -Path $pidFile -NoNewline

Write-Output "Started server at http://127.0.0.1:5001 (PID $($process.Id))"
Write-Output "Logs: $outLog"
