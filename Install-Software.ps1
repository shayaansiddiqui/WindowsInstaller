# Check PowerShell Execution Policy

$currentPolicy = Get-ExecutionPolicy -Scope CurrentUser

$requiredPolicy = "RemoteSigned"  # Required policy to run locally created or signed scripts



if ($currentPolicy -ne $requiredPolicy -and $currentPolicy -ne "Bypass" -and $currentPolicy -ne "Unrestricted") {

    Write-Host "Current Execution Policy is '$currentPolicy', which does not allow this script to run." -ForegroundColor Red

    Write-Host "Required Execution Policy: $requiredPolicy" -ForegroundColor Yellow

    Write-Host "To set the required policy, run the following command in an elevated PowerShell prompt:" -ForegroundColor Yellow

    Write-Host "Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy $requiredPolicy -Force" -ForegroundColor Green

    Write-Host "After setting the policy, re-run this script." -ForegroundColor Yellow

    exit

} else {

    Write-Host "Execution Policy '$currentPolicy' is sufficient to run this script." -ForegroundColor Green

}



# Check if running as Administrator, if not, elevate

if (-NOT ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {

    Write-Host "Script requires Administrator privileges. Attempting to elevate..."

    $arguments = "& '" + $myinvocation.mycommand.definition + "'"

    Start-Process powershell -Verb runAs -ArgumentList $arguments

    exit

}



# Update winget source

winget source update



# Upgrade winget

winget upgrade winget



# Install packages

$packages = @(

    "Python.Python.3.13",

    "9NKSQGP7F2NH",

    "Google.Chrome",

    "Opera.OperaGX",

    "Valve.Steam",

    "Mozilla.Firefox",

    "AgileBits.1Password",

    "AgileBits.1Password.CLI",

    "Google.AndroidStudio",

    "Microsoft.VisualStudioCode",

    "Microsoft.GitCredentialManagerCore",

    "Microsoft.PowerBI",

    "Microsoft.Teams",

    "Microsoft.VisualStudio.2022.Enterprise",

    "Microsoft.WindowsAppRuntime.1.0",

    "Microsoft.WindowsTerminal",

    "GitHub.GitHubDesktop",

    "GitHub.cli",

    "GitHub.GitLFS",

    "EaseUS.PartitionMaster",

    "Microsoft.PowerShell",

    "XP89DCGQ3K6VLD",

    "Microsoft.Office",

    "Microsoft.PowerShell"

)



foreach ($package in $packages) {

    Write-Host "Installing $package..."

    winget install -e --id $package --accept-package-agreements --accept-source-agreements

    if ($LASTEXITCODE -eq 0) {

        Write-Host "$package installed successfully" -ForegroundColor Green

    } else {

        Write-Host "Failed to install $package" -ForegroundColor Red

    }

}



Write-Host "Installation process completed. Press any key to exit..."

$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")