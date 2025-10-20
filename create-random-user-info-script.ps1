# 生成随机命名的PowerShell脚本以获取当前用户信息

# 生成随机文件名
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 10 | ForEach-Object {[char]$_})
$fileName = "${randomName}.ps1"
$filePath = Join-Path -Path $PSScriptRoot -ChildPath $fileName

# 创建PowerShell脚本内容
$scriptContent = @'
# PowerShell脚本：获取当前用户信息
Write-Host "获取当前用户信息..."

# 获取当前用户信息
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain, CsTotalPhysicalMemory
$user = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserSID = $user.User.Value

# 显示用户信息
Write-Host "Windows 产品名称: $($currentUserInfo.WindowsProductName)"
Write-Host "Windows 版本: $($currentUserInfo.WindowsVersion)"
Write-Host "当前用户名: $($currentUserInfo.CsUserName)"
Write-Host "域: $($currentUserInfo.CsDomain)"
Write-Host "总物理内存: $($currentUserInfo.CsTotalPhysicalMemory)"
Write-Host "当前用户 SID: $currentUserSID"

# 获取当前用户环境变量信息
Write-Host "`n当前用户环境变量信息:"
Write-Host "用户名: $env:USERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户配置文件路径: $env:USERPROFILE"
Write-Host "计算机名: $env:COMPUTERNAME"
'@

# 将脚本内容写入随机命名的文件
Set-Content -Path $filePath -Value $scriptContent -Encoding UTF8

Write-Host "已创建PowerShell脚本: $filePath"
Write-Host "脚本内容:"
Get-Content $filePath