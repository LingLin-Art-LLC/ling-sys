@echo off
rem Starts the two PowerShell collectors hidden, then closes. Only used when the
rem app was built by a ling without the proc feature (no proc_start), where the app
rem reaches this through tm_sys_run; with proc_start it starts them directly.
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command "Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','collector.ps1'; Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','collector-audio.ps1'"
exit
