# Script: setcomputername.ps1
# Description: Script to set the computer name and prompts for a restart
# Usage: Run as Administrator

# Define the new computer name
$NewName = Read-Host "Enter the new computer name"

# Rename the computer
Rename-Computer -NewName $NewName - Force

# Prompt to restart
Write-Host "Computer name changed to $NewName. A restart is required."
Restart-Computer -Force