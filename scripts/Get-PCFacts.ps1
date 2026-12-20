# Collects the first facts a technician needs. Changes nothing.
$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem
"Computer : $($cs.Name)  ($($cs.Manufacturer) $($cs.Model))"
"Windows  : $($os.Caption) build $($os.BuildNumber)"
"Last boot: $($os.LastBootUpTime)"
"Memory   : {0:N1} GB total, {1:N1} GB free" -f ($cs.TotalPhysicalMemory/1GB), ($os.FreePhysicalMemory/1MB)
Get-Volume | Where-Object DriveLetter |
  Format-Table DriveLetter, FileSystemLabel, HealthStatus,
    @{n='SizeGB';e={[math]::Round($_.Size/1GB,1)}},
    @{n='FreeGB';e={[math]::Round($_.SizeRemaining/1GB,1)}}
"Automatic services that are not running:"
Get-Service | Where-Object { $_.StartType -eq 'Automatic' -and $_.Status -ne 'Running' } |
  Format-Table Name, DisplayName
"Errors in the System log, last 24 hours:"
Get-WinEvent -FilterHashtable @{LogName='System';Level=1,2;StartTime=(Get-Date).AddDays(-1)} -ErrorAction SilentlyContinue |
  Group-Object ProviderName, Id | Sort-Object Count -Descending |
  Select-Object -First 10 Count, Name | Format-Table -AutoSize
