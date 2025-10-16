# Получить список процессов и сохранить в файл со случайным именем
$processes = Get-Process
$randomFileName = "processes_$(Get-Random).txt"
$processes | Out-File -FilePath $randomFileName
Write-Output "Список процессов сохранен в файл: $randomFileName"