Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0
Set-Service -Name sshd -StartupType Automatic
New-NetFirewallRule -Name sshd -DisplayName "OpenSSH Server" -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22 -ErrorAction SilentlyContinue
$key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIC1rCxcsDMQyHONvbeVHHD1pmVgL/qfMGH/QLI023PWw muse-tianyi"
New-Item -ItemType Directory -Force "$env:USERPROFILE\.ssh" | Out-Null
Set-Content "$env:USERPROFILE\.ssh\authorized_keys" $key
Set-Content "C:\ProgramData\ssh\administrators_authorized_keys" $key
icacls "C:\ProgramData\ssh\administrators_authorized_keys" /inheritance:r /grant "Administrators:F" /grant "SYSTEM:F" | Out-Null
Start-Service sshd
Get-Service sshd
whoami
