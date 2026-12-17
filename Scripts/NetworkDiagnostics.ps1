# Windows IT Diagnostic Toolkit

# Module 3: Network Diagnostics

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "       NETWORK DIAGNOSTICS REPORT" -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Collect network configuration

$Network = Get-NetIPConfiguration |
Where-Object { $_.IPv4Address -ne $null }

# Display network information

foreach ($Adapter in $Network) {

Write-Host "`nNetwork Adapter: $($Adapter.InterfaceAlias)"

Write-Host "IPv4 Address: $($Adapter.IPv4Address.IPAddress)"

Write-Host "Default Gateway: $($Adapter.IPv4DefaultGateway.NextHop)"

Write-Host "DNS Server: $($Adapter.DNSServer.ServerAddresses -join ', ')"

}

Write-Host "`n====================================" -ForegroundColor Cyan
Write-Host "    NETWORK CHECK COMPLETED" -ForegroundColor Green
Write-Host "====================================" -ForegroundColor Cyan