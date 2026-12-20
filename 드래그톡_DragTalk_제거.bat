@echo off
chcp 65001 > nul
echo 드래그톡 (DragTalk) 언어 스튜디오 제거를 시작합니다...

C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Get-CimInstance Win32_Process -Filter \"Name='powershell.exe'\" | Where-Object { $_.CommandLine -like '*Pronounce.ps1*' -or $_.CommandLine -like '*SettingsGUI.ps1*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }"

if exist "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Pronounce_Silent.vbs" del /F /Q "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\Pronounce_Silent.vbs"
C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "`$dp = [Environment]::GetFolderPath('Desktop'); Get-ChildItem -LiteralPath `$dp -Filter '*발음 도우미 설정*' -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue; Get-ChildItem -LiteralPath `$dp -Filter '*드래그톡*' -ErrorAction SilentlyContinue | Remove-Item -Force -ErrorAction SilentlyContinue"

if exist "C:\Scripts\Pronounce.ps1" del /F /Q "C:\Scripts\Pronounce.ps1"
if exist "C:\Scripts\Pronounce_Silent.vbs" del /F /Q "C:\Scripts\Pronounce_Silent.vbs"
if exist "C:\Scripts\NativeCore.cs" del /F /Q "C:\Scripts\NativeCore.cs"
if exist "C:\Scripts\SettingsGUI.ps1" del /F /Q "C:\Scripts\SettingsGUI.ps1"
if exist "C:\Scripts\dragtalk_hq.ico" del /F /Q "C:\Scripts\dragtalk_hq.ico"
if exist "C:\Scripts\pronounce_hq.ico" del /F /Q "C:\Scripts\pronounce_hq.ico"
if exist "C:\Scripts\settings.json" del /F /Q "C:\Scripts\settings.json"
if exist "C:\Scripts\history.json" del /F /Q "C:\Scripts\history.json"

echo 제거가 완료되었습니다!
timeout /t 2 > nul
exit /b