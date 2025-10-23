import random
import string
import os

def generate_random_ps1():
    # PowerShell script content to get current user information
    ps_script_content = '''# PowerShell script to get current user information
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
'''

    # Generate a random filename with .ps1 extension
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.ps1'
    
    # Write the PowerShell script to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(ps_script_content)
    
    print(f"PowerShell script saved to: {random_filename}")
    return random_filename

if __name__ == "__main__":
    generate_random_ps1()