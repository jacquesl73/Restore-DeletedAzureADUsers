# Restore-DeletedAzureADUsers.ps1

This PowerShell script restores soft-deleted Azure AD users (within 30-day retention) and logs the results to a file. Optionally, it can send an email notification upon completion.

## Features
- Restores all soft-deleted users
- Logs actions to a local file
- Optional SMTP email notification

## Requirements
- AzureAD PowerShell Module (`Install-Module AzureAD`)
- Admin permissions to restore users
- SMTP server (if using email alerts)

## Usage
1. Update `$logFile` path and SMTP settings.
2. Run the script in an elevated PowerShell session.
3. Review the log file for results.

## Author
Jacques — Senior IT Infrastructure & Cloud Specialist