# Script: set-dnsconfig.ps1
# Description: Configures a DNS server on a network adapter.
# Usage: Run as Administrator

# List network adapters
Write-Host "Available Network Adapters:" -ForegroundColor Cyan
Get-NetAdapter | Select-Object -Property Name, Status

# Get user inputs
$AdapterName = Read-Host -Prompt "Enter the network adapter name"
$DNSServer = Read-Host -Prompt "Enter the DNS Server Address"

# Set the DNS server
try {
    Set-DnsClientServerAddress -InterfaceAlias $AdapterName -ServerAddresses $DNSServer
    Write-Host "DNS server set to $DNSServer."
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
