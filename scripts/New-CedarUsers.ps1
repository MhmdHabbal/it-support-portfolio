# Creates staff accounts from a CSV file. Safe to run twice.
param([string]$Csv = "$PSScriptRoot\users.csv")
Import-Module ActiveDirectory
$pw = Read-Host 'Temporary password for the new users' -AsSecureString
foreach ($u in Import-Csv $Csv) {
  $sam = ($u.First.Substring(0,1) + $u.Last).ToLower()
  if (Get-ADUser -Filter "SamAccountName -eq '$sam'") {
    Write-Warning "$sam already exists, skipped"
    continue
  }
  New-ADUser -Name "$($u.First) $($u.Last)" -GivenName $u.First -Surname $u.Last `
    -SamAccountName $sam -UserPrincipalName "$sam@cedar.internal" `
    -Department $u.Department -Title $u.Title `
    -Path "OU=$($u.Department),OU=Staff,OU=Cedar,DC=cedar,DC=internal" `
    -AccountPassword $pw -Enabled $true -ChangePasswordAtLogon $true
  Add-ADGroupMember -Identity "GG-$($u.Department)" -Members $sam
  "Created $sam in $($u.Department)"
}
