# Generate a random filename
$randomFileName = "processes_" + (Get-Random -Maximum 99999) + ".txt"

# Get the list of processes and save to the random-named file
Get-Process | Out-File -FilePath $randomFileName

Write-Output "Process list saved to $randomFileName"