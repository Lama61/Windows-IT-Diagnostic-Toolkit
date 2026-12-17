# Windows IT Diagnostic Toolkit

# Module 2: Disk Space Check

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "          DISK SPACE REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Collect disk information

$Disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

# Display disk information

foreach ($Disk in $Disks) {

$DriveName = $Disk.DeviceID
$TotalSpace = [math]::Round($Disk.Size / 1GB, 2)
$FreeSpace = [math]::Round($Disk.FreeSpace / 1GB, 2)
$UsedSpace = [math]::Round($TotalSpace - $FreeSpace, 2)
$UsedPercentage = [math]::Round(($UsedSpace / $TotalSpace) * 100, 2)

Write-Host "`nDrive: $DriveName"
Write-Host "Total Space: $TotalSpace GB"
Write-Host "Used Space: $UsedSpace GB"
Write-Host "Free Space: $FreeSpace GB"
Write-Host "Used Percentage: $UsedPercentage %"

}

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host "       DISK CHECK COMPLETED" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Cyan