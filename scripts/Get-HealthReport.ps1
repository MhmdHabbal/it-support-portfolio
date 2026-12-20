# Builds a simple health page for the listed computers.
param(
  [string[]]$Computers = @('DC01','PC01'),
  [string]$Out = 'C:\Lab\health.html',
  [int]$MinFreePercent = 15
)
$rows = foreach ($c in $Computers) {
  try {
    $os   = Get-CimInstance Win32_OperatingSystem -ComputerName $c -ErrorAction Stop
    $disk = Get-CimInstance Win32_LogicalDisk -ComputerName $c -Filter "DeviceID='C:'" -ErrorAction Stop
    $free = [math]::Round(100 * $disk.FreeSpace / $disk.Size)
    [pscustomobject]@{
      Computer    = $c
      FreeDiskPct = $free
      UptimeDays  = [math]::Round(((Get-Date) - $os.LastBootUpTime).TotalDays, 1)
      Status      = if ($free -lt $MinFreePercent) { 'LOW DISK' } else { 'OK' }
    }
  } catch {
    [pscustomobject]@{ Computer = $c; FreeDiskPct = ''; UptimeDays = ''; Status = 'NOT REACHABLE' }
  }
}
$rows | ConvertTo-Html -Title 'Health report' -PreContent "<h1>Health report $(Get-Date -Format 'yyyy-MM-dd HH:mm')</h1>" |
  Set-Content $Out
$rows | Format-Table
