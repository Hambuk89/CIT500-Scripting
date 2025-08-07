# Script: install-windowsupdates.ps1
# Description: Installs all pending Windows updates.
# Usage: Run as Administrator

# Install module if needed
if (-not (Get-Module -ListAvailable -Name PSWindowsUpdate)) {
    Install-Module -Name PSWindowsUpdate -Force -Scope CurrentUser
}

# Import the module
Import-Module PSWindowsUpdate

# Check and install updates
try {
    Write-Host "Checking for updates..." -ForegroundColor Cyan
    Get-WindowsUpdate
    Write-Host "Installing updates..." -ForegroundColor Cyan
    Install-WindowsUpdate -AcceptAll -IgnoreReboot
    Write-Host "All updates installed. Please restart the computer."
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}