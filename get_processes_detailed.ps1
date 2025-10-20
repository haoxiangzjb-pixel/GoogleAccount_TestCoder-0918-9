# PowerShell script to get a list of processes and save to a file with a random name

# Generate a random filename
$randomName = "processes_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 99999) + ".txt"

# Get the list of processes with selected properties and save to the file
Get-Process | Select-Object Name, Id, CPU, WorkingSet, HandleCount | 
    Sort-Object CPU -Descending | 
    Format-Table -AutoSize | 
    Out-File -FilePath $randomName

Write-Output "Detailed process list saved to: $randomName"