$OutputDir = "output"
if (!(Test-Path $OutputDir)) {
    New-Item -ItemType Directory -Path $OutputDir | Out-Null
}

Write-Output "<Process List>"
Get-Process | Tee-Object -FilePath "$OutputDir\Process_List.csv"

Write-Output "<Network Connections>"
Get-NetTCPConnection -State Established | Tee-Object -FilePath "$OutputDir\Network_Connections.csv"

Write-Output "<Local Users>"
Get-LocalUser | Tee-Object -FilePath "$OutputDir\Local_Users.csv"

Write-Output "<Security Logs (Last 50)>"
Get-WinEvent -LogName Security -MaxEvents 50 |
    Select-Object TimeCreated, Id, LevelDisplayName, Message |
    Tee-Object -FilePath "$OutputDir\Security_Logs.csv"

Write-Output "<Wi-Fi Logs>"
Get-WinEvent -LogName Microsoft-Windows-WLAN-AutoConfig/Operational -MaxEvents 30 |
    Select-Object TimeCreated, Id, LevelDisplayName, Message |
    Tee-Object -FilePath "$OutputDir\WiFi_Logs.csv"

Write-Output "<Task List>"
tasklist /v | Tee-Object -FilePath "$OutputDir\Task_List.csv"

Write-Output "<Netstat>"
netstat -ano | Tee-Object -FilePath "$OutputDir\Netstat.csv"

Write-Output "<Installed Patches>"
wmic qfe list brief | Tee-Object -FilePath "$OutputDir\Installed_Patches.csv"

Write-Output "<Recent Security Logs>"
wevtutil qe Security /c:10 /rd:true /f:text | Tee-Object -FilePath "$OutputDir\Security_Logs_Recent.csv"

Write-Output "<File Hash - cmd.exe>"
Get-FileHash C:\Windows\System32\cmd.exe -Algorithm SHA256 |
    Tee-Object -FilePath "$OutputDir\FileHash_cmd.csv"

Write-Output "<System Info>"
systeminfo | Tee-Object -FilePath "$OutputDir\System_Info.csv"

Write-Output "<Scheduled Tasks>"
Get-ScheduledTask | Tee-Object -FilePath "$OutputDir\Scheduled_Tasks.csv"

Write-Output "<Services>"
Get-Service | Tee-Object -FilePath "$OutputDir\Services.csv"

Write-Output "<Group Policy Result>"
gpresult /r | Tee-Object -FilePath "$OutputDir\GroupPolicy_Result.csv"

Write-Output "`n[+] Incident response data collected in 'output' folder AND displayed on screen."
