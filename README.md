# Windows-IR-Script

## How to Use

1. Open PowerShell as Administrator  
2. Allow script execution temporarily:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   ```
3. Run the script:
   ```powershell
   .\IR_Script.ps1
   ```


## Output

The script will create an `output` folder containing results such as:

- Process_List.csv
- Network_Connections.csv
- Local_Users.csv
- Security_Logs.csv
- WiFi_Logs.csv
- Task_List.csv
- Netstat.csv
- Installed_Patches.csv
- System_Info.csv
- Services.csv
- GroupPolicy_Result.csv
