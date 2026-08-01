$ErrorActionPreference = "Stop"

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$localPythonRoot = Join-Path $env:LOCALAPPDATA "Programs\Python"
$pythonExe = Get-ChildItem -Path $localPythonRoot -Filter python.exe -File -Recurse -ErrorAction SilentlyContinue |
  Where-Object { $_.FullName -notmatch "\\Scripts\\" } |
  Sort-Object FullName -Descending |
  Select-Object -First 1 -ExpandProperty FullName

if (-not $pythonExe) {
  $pythonCommand = Get-Command python.exe -ErrorAction SilentlyContinue
  if ($pythonCommand -and $pythonCommand.Source -notmatch "WindowsApps") {
    $pythonExe = $pythonCommand.Source
  }
}

if (-not $pythonExe) {
  throw "Python was not found. Install Python and open a new PowerShell window."
}

Set-Location $projectRoot
& $pythonExe tools/preview.py
