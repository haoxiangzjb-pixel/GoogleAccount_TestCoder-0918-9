# PowerShell script to get current user information
Write-Host "Getting current user information..."

# Get the current user
$current_user = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$user_principal = New-Object System.Security.Principal.WindowsPrincipal($current_user)

# Display user information
Write-Host "Username: $($current_user.Name)"
Write-Host "User Type: $($user_principal.Identity.AuthenticationType)"
Write-Host "Is Admin: $($user_principal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"

# Alternative method using environment variables
Write-Host ""
Write-Host "Alternative method using environment variables:"
Write-Host "Username: $env:USERNAME"
Write-Host "User Domain: $env:USERDOMAIN"
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "User Profile Path: $env:USERPROFILE"
