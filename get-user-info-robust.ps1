# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information using multiple methods for compatibility
try {
    # Try to get user with Get-LocalUser first (works on Windows 10/Server 2016+)
    $userInfo = Get-LocalUser -Name $env:USERNAME
    $username = $userInfo.Name
    $fullName = $userInfo.FullName
    $enabled = $userInfo.Enabled
    $accountExpires = $userInfo.AccountExpires
    $lastLogon = $userInfo.LastLogon
    $description = $userInfo.Description
}
catch {
    # Fallback to environment variables and .NET methods
    $username = $env:USERNAME
    $fullName = ""
    $enabled = "Unknown (using fallback method)"
    $accountExpires = "N/A"
    $lastLogon = "N/A"
    $description = "N/A"
    
    # Try to get full name from environment
    try {
        $fullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
    }
    catch {
        $fullName = $env:USERFULLNAME
    }
}

# Create a random filename with timestamp for uniqueness
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$randomNumber = Get-Random -Maximum 100000
$randomName = "UserInfo_${timestamp}_${randomNumber}.ps1"

# Prepare user info content to save
$content = @"
# User Information - Generated on $(Get-Date)
Username: $username
Full Name: $fullName
Enabled: $enabled
Account Expires: $accountExpires
Last Logon: $lastLogon
Description: $description
Computer Name: $env:COMPUTERNAME
User Domain: $env:USERDOMAIN
"@ 

# Write the content to the randomly named file
$content | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "User information saved to: $randomName"
Write-Host $content