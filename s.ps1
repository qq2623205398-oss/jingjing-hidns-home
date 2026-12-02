$ErrorActionPreference = "Continue"
$zip = "$env:TEMP\OpenSSH-Win64.zip"
Invoke-WebRequest "https://github.com/PowerShell/Win32-OpenSSH/releases/latest/download/OpenSSH-Win64.zip" -OutFile $zip
Expand-Archive $zip -DestinationPath "C:\Program Files" -Force
$dir = "C:\Program Files\OpenSSH-Win64"
if (Test-Path "$dir\install-sshd.ps1") { powershell -ExecutionPolicy Bypass -File "$dir\install-sshd.ps1" }
Set-Service -Name sshd -StartupType Automatic
New-NetFirewallRule -Name sshd2 -DisplayName "OpenSSH Server 22" -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22 -ErrorAction SilentlyContinue
$key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIC1rCxcsDMQyHONvbeVHHD1pmVgL/qfMGH/QLI023PWw muse-tianyi"
New-Item -ItemType Directory -Force "$env:USERPROFILE\.ssh" | Out-Null
Set-Content "$env:USERPROFILE\.ssh\authorized_keys" $key
Set-Content "C:\ProgramData\ssh\administrators_authorized_keys" $key
icacls "C:\ProgramData\ssh\administrators_authorized_keys" /inheritance:r /grant "Administrators:F" /grant "SYSTEM:F" | Out-Null
Start-Service sshd
Get-Service sshd
whoami
