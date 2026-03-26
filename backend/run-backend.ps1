Set-Location $PSScriptRoot
Write-Host "Starting FoodBridge Backend..." -ForegroundColor Green
Write-Host "Current Directory: $(Get-Location)" -ForegroundColor Cyan
npm start
