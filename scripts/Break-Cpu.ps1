# LAB ONLY. Keeps every CPU core busy until you end the powershell processes.
1..$env:NUMBER_OF_PROCESSORS | ForEach-Object {
  Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile -Command while($true){}'
}
