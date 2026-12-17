# Windows IT Diagnostic Toolkit

# Module 4: Internet Connectivity Test

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "      INTERNET CONNECTIVITY TEST" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Define test destinations

$Targets = @(
"192.168.8.1",
"8.8.8.8",
"google.com"
)

# Test network connectivity

foreach ($Target in $Targets) {

Write-Host "`nTesting connection to: $Target"

$Result = Test-Connection -ComputerName $Target -Count 2 -Quiet

if ($Result) {
    Write-Host "Status: Connected" -ForegroundColor Green
}
else {
    Write-Host "Status: Failed" -ForegroundColor Red
}

}

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host "    CONNECTIVITY TEST COMPLETED" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Cyan