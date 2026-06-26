# Check MiniProjectiveInjective compilation
Write-Host "Checking MiniProjectiveInjective..."
Set-Location (Join-Path $PSScriptRoot "..")
try {
    lake build $args
    Write-Host "MiniProjectiveInjective check complete."
} catch {
    Write-Host "Error: $($_.Exception.Message)"
    exit 1
}
