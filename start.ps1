$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

function Find-Python {
    $candidates = @(
        (Get-Command python -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source -ErrorAction SilentlyContinue),
        (Get-Command py -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source -ErrorAction SilentlyContinue)
    )
    foreach ($dir in @("$env:LOCALAPPDATA\Programs\Python", "C:\Program Files\Python312", "C:\Program Files\Python311")) {
        if (Test-Path $dir) {
            Get-ChildItem $dir -Filter "python.exe" -Recurse -ErrorAction SilentlyContinue | ForEach-Object {
                $candidates += $_.FullName
            }
        }
    }
    foreach ($c in $candidates) {
        if ($c -and (Test-Path $c) -and ($c -notlike "*WindowsApps*")) {
            return $c
        }
    }
    return $null
}

$pyExe = Find-Python
if (-not $pyExe) {
    Write-Host "Python not found. Installing Python 3.12 via winget..." -ForegroundColor Yellow
    winget install -e --id Python.Python.3.12 --accept-package-agreements --accept-source-agreements
    $pyExe = Find-Python
}

if (-not $pyExe) {
    Write-Error "Python could not be located. Please install Python 3.11+ from https://www.python.org/downloads/ and re-run start.bat."
    exit 1
}

if (-not (Test-Path ".venv\Scripts\python.exe")) {
    Write-Host "Creating virtual environment..." -ForegroundColor Cyan
    & $pyExe -m venv .venv
}

$venvPy = Join-Path $PSScriptRoot ".venv\Scripts\python.exe"
Write-Host "Checking dependencies..." -ForegroundColor Cyan
& $venvPy -m pip install --upgrade pip --quiet
& $venvPy -m pip install -r requirements.txt

Write-Host ""
Write-Host "=================================================" -ForegroundColor Green
Write-Host " OmniFlow Studio running at http://127.0.0.1:8080" -ForegroundColor Green
Write-Host " Press Ctrl+C to stop the server." -ForegroundColor DarkGray
Write-Host "=================================================" -ForegroundColor Green
Start-Process "http://127.0.0.1:8080"
& $venvPy -m uvicorn app.main:app --host 127.0.0.1 --port 8080
