# Script: joindomain.ps1
# Description: Script to join the computer to a domain
# Usage: Run as Administrator

# Prompt for domain information
$domainName = Read-Host -Prompt "Enter the domain name"
$DomainUser = Read-Host -Prompt "Enter domain admin username"
$Domainpassword = Read-Host -Prompt "Enter domain admin password" -AsSecureString

# Create credential object
$Credential = New-Object System.Management.Automation.PSCredential ($DomainUser, $Domainpassword)


# Join the domain
try {
    Add-Computer -DomainName $domainName -Credential $Credential -Force
    Write-Host "Computer successfully joined to $DomainName. A restart is required."
    Restart-Computer -Force
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}
