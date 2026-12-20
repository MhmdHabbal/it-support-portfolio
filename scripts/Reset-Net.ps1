# Undoes everything Break-Net.ps1 can do.
$a = (Get-NetAdapter | Select-Object -First 1).Name
Enable-NetAdapter -Name $a -Confirm:$false
Start-Sleep 3
Remove-NetRoute -InterfaceAlias $a -DestinationPrefix 0.0.0.0/0 -Confirm:$false -ErrorAction SilentlyContinue
Get-NetIPAddress -InterfaceAlias $a -AddressFamily IPv4 -PrefixOrigin Manual -ErrorAction SilentlyContinue | Remove-NetIPAddress -Confirm:$false
Set-NetIPInterface -InterfaceAlias $a -Dhcp Enabled
Set-DnsClientServerAddress -InterfaceAlias $a -ResetServerAddresses
Remove-NetFirewallRule -DisplayName 'LabBlockWeb' -ErrorAction SilentlyContinue
$h = 'C:\Windows\System32\drivers\etc\hosts'
(Get-Content $h) | Where-Object { $_ -notmatch 'www.wikipedia.org' } | Set-Content $h
ipconfig /renew | Out-Null
ipconfig /flushdns | Out-Null
'Network settings reset.'
