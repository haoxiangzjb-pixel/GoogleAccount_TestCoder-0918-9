# 生成随机文件名（8个字符）
$randomChars = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object { [char]$_ })
$outputFile = "${randomChars}.ps1"

# 获取当前用户信息
$userInfo = @"
# 当前用户信息报告
# 生成时间: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')

用户名: $env:USERNAME
用户域: $env:USERDOMAIN
用户主目录: $env:USERPROFILE
计算机名: $env:COMPUTERNAME
操作系统: $env:OS
处理器架构: $env:PROCESSOR_ARCHITECTURE
PowerShell版本: $($PSVersionTable.PSVersion.ToString())
"@

# 将用户信息保存到随机命名的.ps1文件
Set-Content -Path $outputFile -Value $userInfo -Encoding UTF8

# 输出结果
Write-Host "用户信息已成功保存到文件: $outputFile"
Write-Host "`n文件内容预览:"
Get-Content $outputFile
