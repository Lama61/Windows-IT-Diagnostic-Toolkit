# Windows IT Diagnostic Toolkit
# Module 5: Diagnostic Report Generator

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "     DIAGNOSTIC REPORT GENERATOR" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Define project folders
$ProjectRoot = Split-Path -Parent $PSScriptRoot
$ReportsFolder = Join-Path $ProjectRoot "Reports"

# Create Reports folder if it does not exist
if (!(Test-Path $ReportsFolder)) {
    New-Item -ItemType Directory -Path $ReportsFolder | Out-Null
}

# Generate report filename
$Date = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$ReportPath = Join-Path $ReportsFolder "DiagnosticReport_$Date.txt"

# Define diagnostic scripts
$Scripts = @(
    "SystemInfo.ps1",
    "DiskCheck.ps1",
    "NetworkDiagnostics.ps1",
    "ConnectivityTest.ps1"
)

# Add report header
"WINDOWS IT SUPPORT DIAGNOSTIC REPORT" | Out-File $ReportPath
"Computer Name: $env:COMPUTERNAME" | Out-File $ReportPath -Append
"Date: $(Get-Date)" | Out-File $ReportPath -Append
"`n====================================" | Out-File $ReportPath -Append

# Execute and collect results
foreach ($Script in $Scripts) {

    $ScriptPath = Join-Path $PSScriptRoot $Script

    "`nRUNNING: $Script" | Out-File $ReportPath -Append
    "------------------------------------" | Out-File $ReportPath -Append

    if (Test-Path $ScriptPath) {

        try {
            $Output = & $ScriptPath *>&1 | Out-String
            $Output | Out-File $ReportPath -Append
        }
        catch {
            "Error running script: $_" | Out-File $ReportPath -Append
        }
    }
    else {
        "Script not found: $Script" | Out-File $ReportPath -Append
    }
}

# Generate diagnostic health summary

"`n====================================" | Out-File $ReportPath -Append
"DIAGNOSTIC HEALTH SUMMARY" | Out-File $ReportPath -Append
"====================================" | Out-File $ReportPath -Append

# Check available disk space

$Disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

$FreePercentage = [math]::Round(
($Disk.FreeSpace / $Disk.Size) * 100, 2
)

if ($FreePercentage -ge 15) {
"Disk Status: Healthy ($FreePercentage% free)" | Out-File $ReportPath -Append
}
else {
"Disk Status: Warning ($FreePercentage% free)" | Out-File $ReportPath -Append
}

# Check internet connectivity

$InternetStatus = Test-Connection -ComputerName "8.8.8.8" -Count 2 -Quiet

if ($InternetStatus) {
"Internet Status: Connected" | Out-File $ReportPath -Append
}
else {
"Internet Status: Failed" | Out-File $ReportPath -Append
}

"`nDIAGNOSTIC REPORT COMPLETED" | Out-File $ReportPath -Append