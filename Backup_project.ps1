
# AWS Blog Project - Local Backup Automation

$ProjectRoot = Split-Path -Parent $PSScriptRoot
$BackupFolder = Join-Path $ProjectRoot "Project_Backups"

# Create the backup folder if it does not exist
if (!(Test-Path $BackupFolder)) {
    New-Item -ItemType Directory -Path $BackupFolder | Out-Null
}

# Create a timestamp for the backup filename
$Timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$BackupFile = Join-Path $BackupFolder "AWS_Project_Backup_$Timestamp.zip"

# Get project items, excluding the backup folder
$Items = Get-ChildItem -Path $ProjectRoot -Force |
    Where-Object { $_.Name -ne "Project_Backups" } |
    ForEach-Object { $_.FullName }

# Compress project files
Compress-Archive -Path $Items -DestinationPath $BackupFile

# Display backup result
Write-Host ""
Write-Host "Backup completed successfully!"
Write-Host "Backup location:"
Write-Host $BackupFile
