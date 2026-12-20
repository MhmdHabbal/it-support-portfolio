# LAB ONLY. Creates one random network fault. Don't read the answer first!
$a = (Get-NetAdapter | Where-Object Status -eq 'Up' | Select-Object -First 1).Name
switch (Get-Random -Minimum 1 -Maximum 6) {
  1 { Set-DnsClientServerAddress -InterfaceAlias $a -ServerAddresses 10.10.10.99 }
  2 { New-NetIPAddress -InterfaceAlias $a -IPAddress 10.10.20.50 -PrefixLength 24 -DefaultGateway 10.10.20.1 | Out-Null }
  3 { Disable-NetAdapter -Name $a -Confirm:$false }
  4 { Add-Content C:\Windows\System32\drivers\etc\hosts "`r`n127.0.0.1 www.wikipedia.org" }
  5 { New-NetFirewallRule -DisplayName 'LabBlockWeb' -Direction Outbound -Protocol TCP -RemotePort 80,443 -Action Block | Out-Null }
}
'Fault created. The user says: "Wikipedia does not open."'
