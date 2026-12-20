# Disables a leaver in Active Directory and records their groups first.
param([Parameter(Mandatory)][string]$User)
Import-Module ActiveDirectory
$u = Get-ADUser $User -Properties MemberOf
New-Item C:\Lab\leavers -ItemType Directory -Force | Out-Null
$u.MemberOf | Set-Content "C:\Lab\leavers\$User-groups.txt"
Disable-ADAccount $u
$u.MemberOf | ForEach-Object { Remove-ADGroupMember $_ -Members $u -Confirm:$false }
Set-ADUser $u -Description "Left $(Get-Date -Format yyyy-MM-dd)"
Move-ADObject $u.DistinguishedName -TargetPath "OU=Leavers,OU=Cedar,DC=cedar,DC=internal"
"$User disabled, removed from $(@($u.MemberOf).Count) groups and moved to Leavers"
