Write-Host "=== System Health Check - Faith Mbuya ===" -ForegroundColor Cyan
Write-Host "Computer: $env:COMPUTERNAME"
Write-Host "Date: $(Get-Date)"
Write-Host ""

Write-Host "--- DISK SPACE ---" -ForegroundColor Yellow
Get-PSDrive C | Select-Object Used, Free, @{Name="FreeGB"; Expression={[math]::Round($_.Free/1GB,2)}} | Format-Table

Write-Host "--- CPU & MEMORY ---" -ForegroundColor Yellow
Get-CimInstance Win32_OperatingSystem | Select-Object LastBootUpTime, TotalVisibleMemorySize, FreePhysicalMemory | Format-List

Write-Host "--- LAST UPDATES ---" -ForegroundColor Yellow
Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 5 HotFixID, Description, InstalledOn | Format-Table

Write-Host "--- IMPORTANT SERVICES ---" -ForegroundColor Yellow
$Services = @("Spooler", "wuauserv", "WinDefend", "Dhcp", "Dnscache")
foreach ($Service in $Services) {
    $Status = Get-Service -Name $Service -ErrorAction SilentlyContinue
    if ($Status) {
        Write-Host "$($Status.DisplayName): $($Status.Status)" -ForegroundColor Green
    } else {
        Write-Host "$Service: Not Found" -ForegroundColor Red
    }
}

Write-Host ""
Write-Host "--- UPTIME ---" -ForegroundColor Yellow
$Uptime = (Get-Date) - (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
Write-Host "Uptime: $($Uptime.Days) days, $($Uptime.Hours) hours, $($Uptime.Minutes) minutes"

Write-Host ""
Write-Host "Check complete. Document any issues found." -ForegroundColor Green
