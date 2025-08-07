# Script: set-regionalsettings.ps1
# Description: Configures regional settings for system and user language.
# Usage: Run as Administrator

# Prompt for regional settings
$Culture = Read-Host -Prompt "Enter the regional setting (e.g., en-US for US English)"

# Apply settings
try {
    Set-WinUILanguageOverride -Language $Culture
    Set-WinSystemLocale -SystemLocale $Culture
    Set-WinUserLanguageList -LanguageList $Culture -Force
    Write-Host "Regional setting set to $Culture."
} catch {
    Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Red
}