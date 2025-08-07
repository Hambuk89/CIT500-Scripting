# Script: set-timezone.ps1
# Description: Script to set the time zone
# Usage: Run as Administrator

#List available  time zone
Write-Host "Available Time Zones:" -ForegroundColor Cyan
Get-TimeGet-TimeZone -ListAvailable | Select-Object -Property Id

# Prompt for the time zone
$TimeZone = Read-Host -Prompt "Enter the time zone (e.g., 'Pacific Standard Time')"

# Set the time zone
try {
    Set-TimeZone -Id $TimeZone
    Write-Host "Time zone set to $TimeZone."
} catch {
    Write-Host "Invalid Time Zone. Error: $($_.Exception.Message)" -ForegroundColor Red
}
