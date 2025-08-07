# Script: set-networkconfig.ps1
# Description: Configures IP, subnet mask, and default gateway.
# Usage: Run as Administrator

# List network adapters
Write-Host "Available Network Adapters:" -ForegroundColor Cyan
Get-NetAdapter | Select-Object -Property Name, Status

# Get user inputs
$AdapterName = Read-Host -Prompt "Enter the network adapter name"
$IPAddress = Read-Host -Prompt "Enter the IP Address"
$SubnetMask = Read-Host -Prompt "Enter the Subnet Mask (e.g., 24)"
$Gateway = Read-Host -Prompt "Enter the Default Gateway"

# Set the IP configuration
try {
    New-NetIPAddress -InterfaceAlias $AdapterName -IPAddress $IPAddress -PrefixLength $SubnetMask -DefaultGateway $Gateway
    Write-Host "Network configuration set successfully."
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}