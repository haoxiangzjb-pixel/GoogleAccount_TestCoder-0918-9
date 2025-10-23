# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get current user details
$current_user = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$user_principal = New-Object System.Security.Principal.WindowsPrincipal($current_user)

Write-Host "Username: $($current_user.Name)"
Write-Host "User Type: $($current_user.User)"
Write-Host "Is Administrator: $($user_principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Alternative method using environment variables
Write-Host ""
Write-Host "Alternative method using environment variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"

# Get additional user information
$user_info = @{
    Name = $env:USERNAME
    Domain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    IsAdmin = $user_principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator)
    HomeDirectory = $env:USERPROFILE
}

$user_info