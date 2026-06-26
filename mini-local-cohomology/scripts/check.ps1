# Smoke check script for mini-local-cohomology (PowerShell)
Write-Host "mini-local-cohomology check..."
lake build 2>&1
if ($LASTEXITCODE -eq 0) { Write-Host "BUILD OK" } else { Write-Host "BUILD FAILED" }
