# Windows IT Diagnostic Toolkit

# Module 1: System Information

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "       SYSTEM INFORMATION REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Collect system information

$ComputerName = $env:COMPUTERNAME
$UserName = $env:USERNAME
$WindowsVersion = (Get-CimInstance Win32_OperatingSystem).Caption
$RAM = [math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB, 2)
$Processor = (Get-CimInstance Win32_Processor).Name

# Display information

Write-Host "`nComputer Name: $ComputerName"
Write-Host "User Name: $UserName"
Write-Host "Windows Version: $WindowsVersion"
Write-Host "Installed RAM: $RAM GB"
Write-Host "Processor: $Processor"

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host "       SYSTEM CHECK COMPLETED" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Cyan