# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = Get-LocalUser -Name $env:USERNAME
# Alternative: $userInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()

# Create a random filename
$randomName = "UserInfo_" + (Get-Random -Maximum 10000).ToString() + ".ps1"

# Prepare user info content to save
$content = @"
# User Information
Username: $($userInfo.Name)
Full Name: $($userInfo.FullName)
Enabled: $($userInfo.Enabled)
Account Expires: $($userInfo.AccountExpires)
Last Logon: $($userInfo.LastLogon)
Description: $($userInfo.Description)
"@

# Write the content to the randomly named file
$content | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "User information saved to: $randomName"
Write-Host $content