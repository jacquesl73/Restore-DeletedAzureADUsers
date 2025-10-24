<#
.SYNOPSIS
Restores soft-deleted Azure AD users and logs the results to a file.

.DESCRIPTION
This script connects to Azure AD, identifies users in a soft-deleted state,
restores them, and logs the outcome. Optional email notification can be enabled.

.NOTES
Author: Jacques
Date: October 2025
#>

# Connect to Azure AD
Connect-AzureAD

# Set log file path
$logFile = "C:\Logs\AzureADRecoveryLog.txt"
Add-Content -Path $logFile -Value "Recovery started at $(Get-Date)`n"

# Get all soft-deleted users
$deletedUsers = Get-AzureADUser -All $true | Where-Object { $_.AccountEnabled -eq $false }

# Restore each user and log result
foreach ($user in $deletedUsers) {
    try {
        Restore-AzureADUser -ObjectId $user.ObjectId
        $message = "Restored: $($user.UserPrincipalName)"
        Write-Host $message
        Add-Content -Path $logFile -Value $message
    } catch {
        $errorMsg = "Failed to restore: $($user.UserPrincipalName) - $($_.Exception.Message)"
        Write-Host $errorMsg
        Add-Content -Path $logFile -Value $errorMsg
    }
}

Add-Content -Path $logFile -Value "`nRecovery completed at $(Get-Date)"

# OPTIONAL: Send email notification (requires SMTP setup)
<# 
$smtpServer = "smtp.yourdomain.com"
$from = "admin@yourdomain.com"
$to = "itteam@yourdomain.com"
$subject = "Azure AD Recovery Completed"
$body = Get-Content -Path $logFile | Out-String

Send-MailMessage -From $from -To $to -Subject $subject -Body $body -SmtpServer $smtpServer
#>