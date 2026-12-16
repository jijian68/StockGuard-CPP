$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
cmake -S . -B build -A x64
cmake --build build --config Release
Write-Host "Build complete: $PSScriptRoot\build\Release\StockGuard.exe"
