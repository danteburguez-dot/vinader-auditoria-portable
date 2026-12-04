@echo off
title Vinader Computacion - Auditoria
net session >nul 2>&1
if %errorlevel% neq 0 (
  echo Solicitando permiso de administrador ^(acepta la ventana azul^)...
  powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
  exit /b
)
pushd "%~dp0"
echo.
echo  ============================================
echo   VINADER COMPUTACION - Auditoria portable
echo  ============================================
echo.
echo  [1/4] Reparando asociacion .hta ...
assoc .hta=htafile >nul
ftype htafile="C:\Windows\System32\mshta.exe" "%%1" %%* >nul
echo        Listo.
echo  [2/4] Extrayendo la aplicacion ...
  powershell -NoProfile -Command "\=[IO.File]::ReadAllText('%~f0',[Text.Encoding]::Default); \=\.LastIndexOf('#HTA#'); \=\.Substring(\+5) -replace '(?m)^::HTALINE::',''; [IO.Directory]::CreateDirectory('%~d0\Vinader') | Out-Null; [IO.File]::WriteAllText('%~d0\Vinader\Vinader.hta',\,[Text.Encoding]::UTF8)"
echo        Listo.
echo  [3/4] Instalando autoejecucion al conectar el USB ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "\ = Get-Content -LiteralPath '%~f0' -Raw; \ = \.LastIndexOf('#PS#'); Invoke-Expression \.Substring(\+4)"
echo  [4/4] Abriendo la auditoria ...
start "" mshta.exe "%~d0\Vinader\Vinader.hta"
echo.
echo  [LISTO] Puedes cerrar esta ventana. La app ya esta abierta.
popd
exit /b
#PS#
::PSLINE::\Stop = 'Stop', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }try {, ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }  \ = Join-Path \C:\ProgramData 'Vinader', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }  New-Item -ItemType Directory -Force -Path $d | Out-Null, ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }  $v = Join-Path $d 'AutoLaunch.vbs', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }  \ = 'Vinader\Vinader.hta', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }  $vbsCode = @(, ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'Option Explicit', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'Dim wsh, fso, d, i', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'Set wsh = CreateObject("WScript.Shell")', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'Set fso = CreateObject("Scripting.FileSystemObject")', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'For i = 1 To 15', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'  For Each d In Array("D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z")', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'    If fso.FileExists(d & ":\__APP_REL__") Then', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'      wsh.Run "mshta.exe """ & d & ":\__APP_REL__""", 1, False', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'      WScript.Quit', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'    End If', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'  Next', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'  WScript.Sleep 1500', ) -join $nl   $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)   $vbsCode | Set-Content -Path $v -Encoding Ascii   \ = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'   $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler   $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }   $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')   $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)   \ = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited   Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \ -Action \ -Settings \ -Principal \ -Force | Out-Null   Write-Host '       [OK] Autoejecucion instalada/actualizada.' } catch {   Write-Host ('       [X] Error: ' + \.Exception.Message) }'Next'
#HTA#
::HTALINE::<!DOCTYPE html>
::HTALINE::<html>
::HTALINE::<head>
::HTALINE::<title>Vinader Computacion - Auditoria Portable</title>
::HTALINE::<meta http-equiv="x-ua-compatible" content="IE=edge" />
::HTALINE::<meta charset="utf-8" />
::HTALINE::<HTA:APPLICATION ID="vinader"
::HTALINE::  APPLICATIONNAME="VinaderAuditor"
::HTALINE::  BORDER="thin"
::HTALINE::  BORDERSTYLE="normal"
::HTALINE::  INNERBORDER="no"
::HTALINE::  CAPTION="yes"
::HTALINE::  MAXIMIZEBUTTON="yes"
::HTALINE::  MINIMIZEBUTTON="yes"
::HTALINE::  SHOWINTASKBAR="yes"
::HTALINE::  SINGLEINSTANCE="yes"
::HTALINE::  SYSMENU="yes"
::HTALINE::  SCROLL="yes"
::HTALINE::  VERSION="1.0"
::HTALINE::  WINDOWSTATE="normal" />
::HTALINE::<style>
::HTALINE::  * { box-sizing: border-box; }
::HTALINE::  body { font-family: 'Segoe UI', Arial, sans-serif; background:#0f172a; color:#e2e8f0; margin:0; padding:20px; }
::HTALINE::  h1 { color:#7dd3fc; font-size:26px; margin:0 0 4px 0; }
::HTALINE::  h2 { color:#38bdf8; font-size:18px; margin:24px 0 8px 0; border-bottom:1px solid #1e3a5f; padding-bottom:4px; }
::HTALINE::  h3 { color:#94a3b8; font-size:14px; margin:18px 0 6px 0; text-transform:uppercase; letter-spacing:1px; }
::HTALINE::  .sub { color:#64748b; font-size:13px; margin-bottom:18px; }
::HTALINE::  .card { background:#1e293b; border:1px solid #334155; border-radius:10px; padding:18px 22px; margin-bottom:14px; }
::HTALINE::  .btn { display:inline-block; border:0; border-radius:8px; padding:12px 26px; font-size:15px; font-weight:600; cursor:pointer; margin:6px 8px 0 0; color:#fff; }
::HTALINE::  .btn-ok    { background:#16a34a; }
::HTALINE::  .btn-ok:hover { background:#15803d; }
::HTALINE::  .btn-no    { background:#475569; }
::HTALINE::  .btn-no:hover { background:#64748b; }
::HTALINE::  .btn-blue  { background:#0284c7; }
::HTALINE::  .btn-blue:hover { background:#0369a1; }
::HTALINE::  .btn-warn  { background:#b45309; }
::HTALINE::  .btn-warn:hover { background:#92400e; }
::HTALINE::  .btn:disabled { background:#334155; color:#64748b; cursor:default; }
::HTALINE::  table { width:100%; border-collapse:collapse; font-size:13px; margin-top:6px; }
::HTALINE::  th { background:#0c4a6e; color:#bae6fd; text-align:left; padding:7px 10px; }
::HTALINE::  td { border-bottom:1px solid #334155; padding:7px 10px; vertical-align:top; }
::HTALINE::  tr:hover td { background:#1e293b; }
::HTALINE::  .ok    { color:#4ade80; font-weight:700; }
::HTALINE::  .warn  { color:#fbbf24; font-weight:700; }
::HTALINE::  .crit  { color:#f87171; font-weight:700; }
::HTALINE::  .estado { white-space:nowrap; }
::HTALINE::  .big { font-size:20px; }
::HTALINE::  .centro { text-align:center; margin-top:60px; }
::HTALINE::  .resumen li { margin:5px 0; }
::HTALINE::  .meta { font-size:13px; color:#94a3b8; }
::HTALINE::  .meta b { color:#e2e8f0; }
::HTALINE::  input[type=text], input[type=password] { background:#0f172a; color:#e2e8f0; border:1px solid #475569; border-radius:6px; padding:8px 10px; font-size:14px; width:340px; }
::HTALINE::  label.field { display:block; margin:10px 0 2px 0; color:#94a3b8; font-size:13px; }
::HTALINE::  .nota { color:#64748b; font-size:12px; margin-top:6px; }
::HTALINE::  .okmsg { color:#4ade80; }
::HTALINE::  .errmsg { color:#f87171; }
::HTALINE::  .spinner { color:#38bdf8; font-size:16px; }
::HTALINE::  .count { font-size:44px; color:#fbbf24; font-weight:700; margin:8px 0 0 0; }
::HTALINE::  .imp td { background:#3b2a12; }
::HTALINE::  .imp td:first-child { border-left:3px solid #fbbf24; }
::HTALINE::  tr.imp:hover td { background:#4a3415; }
::HTALINE::</style>
::HTALINE::</head>
::HTALINE::<body>
::HTALINE::<div id="app"></div>
::HTALINE::
::HTALINE::<script language="javascript" type="text/javascript">
::HTALINE::// ============================================================
::HTALINE:://  Vinader Computacion - Auditoria Portable de Componentes
::HTALINE:://  v1.0  |  Ejecutar con doble clic desde el pendrive
::HTALINE::// ============================================================
::HTALINE::
::HTALINE::var CFG_FILE = 'vinader_config.json';
::HTALINE::var CFG = { tecnico:'', auto:'1' };
::HTALINE::var REP = null; // resultado del ultimo analisis
::HTALINE::var ERRORES = []; // registro detallado de errores del proceso
::HTALINE::var DBG = [];
::HTALINE::
::HTALINE::function dbgLog(s) {
::HTALINE::  DBG.push((new Date()).toLocaleTimeString() + ' - ' + s);
::HTALINE::  try {
::HTALINE::    var st = new ActiveXObject('ADODB.Stream');
::HTALINE::    st.Type = 2; st.Charset = 'utf-8'; st.Open();
::HTALINE::    st.WriteText(DBG.join('\r\n'));
::HTALINE::    st.SaveToFile(baseDir() + '\\vinader_debug.txt', 2);
::HTALINE::    st.Close();
::HTALINE::  } catch (e) { /* depuracion no bloquea */ }
::HTALINE::}
::HTALINE::
::HTALINE::function logErr(src, msg) {
::HTALINE::  ERRORES.push({ src: src, msg: String(msg == null ? '' : msg), t: (new Date()).toLocaleTimeString() });
::HTALINE::  dbgLog('ERROR ' + src + ': ' + msg);
::HTALINE::}
::HTALINE::
::HTALINE::// ---------------- utilidades basicas ----------------
::HTALINE::
::HTALINE::function baseDir() {
::HTALINE::  var u = unescape(document.URL);
::HTALINE::  u = u.replace(/^file:\/\/+/i, '');      // quita file:// (2+ barras)
::HTALINE::  u = u.replace(/\//g, '\\');             // slashes -> backslashes
::HTALINE::  u = u.replace(/^\\+([A-Za-z]:)/, '$1'); // \F:\ -> F:\
::HTALINE::  return u.substring(0, u.lastIndexOf('\\'));
::HTALINE::}
::HTALINE::
::HTALINE::function fso() { return new ActiveXObject('Scripting.FileSystemObject'); }
::HTALINE::
::HTALINE::function esc(s) {
::HTALINE::  return String(s == null ? '' : s).split('&').join('&amp;').split('<').join('&lt;').split('>').join('&gt;');
::HTALINE::}
::HTALINE::
::HTALINE::function jstr(v) {
::HTALINE::  v = String(v == null ? '' : v);
::HTALINE::  return '"' + v.replace(/\\/g,'\\\\').replace(/"/g,'\\"').replace(/\r/g,'\\r').replace(/\n/g,'\\n') + '"';
::HTALINE::}
::HTALINE::
::HTALINE::function fmtGB(bytes) {
::HTALINE::  var b = parseFloat(bytes);
::HTALINE::  if (isNaN(b) || b <= 0) return '?';
::HTALINE::  if (b >= 1073741824) return (Math.round(b / 1073741824 * 10) / 10) + ' GB';
::HTALINE::  return Math.round(b / 1048576) + ' MB';
::HTALINE::}
::HTALINE::
::HTALINE::function ghz(khz) {
::HTALINE::  var n = parseFloat(khz);
::HTALINE::  if (isNaN(n)) return '?';
::HTALINE::  return Math.round(n / 1000 * 100) / 100;
::HTALINE::}
::HTALINE::
::HTALINE::function wmiDate(d) {
::HTALINE::  // formato WMI: AAAAMMDDhhmmss...
::HTALINE::  d = String(d || '');
::HTALINE::  if (d.length < 14) return d;
::HTALINE::  return d.substr(0,4) + '-' + d.substr(4,2) + '-' + d.substr(6,2) + ' ' + d.substr(8,2) + ':' + d.substr(10,2);
::HTALINE::}
::HTALINE::
::HTALINE::function tr(s) {
::HTALINE::  return String(s == null ? '' : s).replace(/^\s+|\s+$/g, '');
::HTALINE::}
::HTALINE::
::HTALINE::// nomenclaturas estandar SMBIOS / WMI
::HTALINE::var RAM_TYPE = { 20:'DDR', 21:'DDR2', 22:'DDR2 FB-DIMM', 24:'DDR3', 25:'FBD2', 26:'DDR4', 34:'DDR5' };
::HTALINE::function ramTypeName(t) {
::HTALINE::  t = parseInt(t, 10);
::HTALINE::  if (RAM_TYPE[String(t)]) return RAM_TYPE[String(t)];
::HTALINE::  return (t > 0) ? ('Tipo ' + t) : 'tipo no reportado';
::HTALINE::}
::HTALINE::var RAM_FF = { 0:'Desconocido', 8:'DIMM', 12:'SODIMM' };
::HTALINE::var BATT_CHEM = { 1:'Otra', 2:'Desconocida', 3:'Plomo-acido', 4:'Ni-Cd', 5:'Ni-MH', 6:'Li-ion', 7:'Zinc-aire', 8:'Li-Po' };
::HTALINE::var DISK_BUS = { 1:'SCSI', 2:'ATAPI', 3:'SSA', 4:'Fibre Channel', 5:'iSCSI', 6:'SAS', 7:'SATA', 8:'SD', 9:'MMC', 10:'Virtual', 11:'Virtual', 12:'Storage Spaces', 17:'NVMe', 18:'Reservado' };
::HTALINE::
::HTALINE::function objKeys(o) {
::HTALINE::  var r = [];
::HTALINE::  for (var k in o) if (o.hasOwnProperty(k)) r.push(k);
::HTALINE::  return r;
::HTALINE::}
::HTALINE::
::HTALINE::function toJsArr(v) {
::HTALINE::  try { return new VBArray(v).toArray(); } catch (e) {
::HTALINE::    return (v === null || v === undefined) ? [] : [String(v)];
::HTALINE::  }
::HTALINE::}
::HTALINE::
::HTALINE::function pad(n, w) {
::HTALINE::  n = String(n);
::HTALINE::  while (n.length < w) n = '0' + n;
::HTALINE::  return n;
::HTALINE::}
::HTALINE::
::HTALINE::function each(ns, wql, cb) {
::HTALINE::  try {
::HTALINE::    var loc = new ActiveXObject('WbemScripting.SWbemLocator');
::HTALINE::    var srv = loc.ConnectServer('.', ns);
::HTALINE::    var e = new Enumerator(srv.ExecQuery(wql));
::HTALINE::    while (!e.atEnd()) { cb(e.item()); e.moveNext(); }
::HTALINE::  } catch (err) {
::HTALINE::    logErr('WMI [' + ns + '] ' + wql, (err && err.message) ? err.message : String(err));
::HTALINE::  }
::HTALINE::}
::HTALINE::
::HTALINE::// ---------------- configuracion (se guarda en el pendrive) ----------------
::HTALINE::
::HTALINE::function loadCfg() {
::HTALINE::  try {
::HTALINE::    var p = baseDir() + '\\' + CFG_FILE;
::HTALINE::    if (fso().FileExists(p)) {
::HTALINE::      var t = fso().OpenTextFile(p, 1).ReadAll();
::HTALINE::      var re = /"(tecnico|auto)"\s*:\s*"((?:[^"\\]|\\.)*)"/g;
::HTALINE::      var m;
::HTALINE::      while ((m = re.exec(t)) !== null) {
::HTALINE::        CFG[m[1]] = m[2].replace(/\\"/g, '"').replace(/\\\\/g, '\\').replace(/\\r/g, '\r').replace(/\\n/g, '\n');
::HTALINE::      }
::HTALINE::    }
::HTALINE::  } catch (e) {}
::HTALINE::}
::HTALINE::
::HTALINE::function saveCfg() {
::HTALINE::  var keys = ['tecnico','auto'];
::HTALINE::  var s = '{';
::HTALINE::  for (var i = 0; i < keys.length; i++) {
::HTALINE::    if (i) s += ',';
::HTALINE::    s += jstr(keys[i]) + ':' + jstr(CFG[keys[i]]);
::HTALINE::  }
::HTALINE::  s += '}';
::HTALINE::  var st = new ActiveXObject('ADODB.Stream');
::HTALINE::  st.Type = 2; st.Charset = 'utf-8'; st.Open();
::HTALINE::  st.WriteText(s);
::HTALINE::  st.SaveToFile(baseDir() + '\\' + CFG_FILE, 2);
::HTALINE::  st.Close();
::HTALINE::}
::HTALINE::
::HTALINE::// ---------------- vistas ----------------
::HTALINE::
::HTALINE::function show(html) { document.getElementById('app').innerHTML = html; }
::HTALINE::
::HTALINE::function esNavegador() {
::HTALINE::  try {
::HTALINE::    new ActiveXObject('Scripting.FileSystemObject'); // prueba real (typeof miente en mshta IE=edge)
::HTALINE::    return false;
::HTALINE::  } catch (e) { return true; }
::HTALINE::}
::HTALINE::
::HTALINE::function htmlNavegador() {
::HTALINE::  return '<div class="centro"><h1>VINADER COMPUTACI&Oacute;N<\/h1>' +
::HTALINE::    '<div class="card" style="max-width:640px;margin:30px auto;text-align:left;">' +
::HTALINE::    '<p class="big" style="margin-top:0;"><span class="crit">&#9679; Est&aacute;s viendo la app en el NAVEGADOR (Chrome/Edge), no la app real.<\/span><\/p>' +
::HTALINE::    '<p>El navegador <b>no puede leer el hardware<\/b> del equipo: es una limitaci&oacute;n de seguridad de todos los navegadores.<\/p>' +
::HTALINE::    '<p><b>Cierra esta ventana<\/b> y abre la aplicaci&oacute;n as&iacute; (cualquiera):<\/p>' +
::HTALINE::    '<p class="meta">&bull; Doble clic en <b>VINADER.bat<\/b> de la ra&iacute;z del pendrive (recomendado).<br/>' +
::HTALINE::    '&bull; Doble clic en <b>Vinader.hta<\/b> dentro de la carpeta.<br/>' +
::HTALINE::    '&bull; O simplemente <b>reconecta el pendrive<\/b>: esta PC ya tiene la autoejecuci&oacute;n instalada.<\/p>' +
::HTALINE::    '<\/div><\/div>';
::HTALINE::}
::HTALINE::
::HTALINE::function viewWelcome() {
::HTALINE::  show(
::HTALINE::    '<div class="centro">' +
::HTALINE::      '<h1>VINADER COMPUTACI&Oacute;N<\/h1>' +
::HTALINE::      '<div class="sub">Auditor&iacute;a portable de componentes &mdash; v1.0<\/div>' +
::HTALINE::      '<div class="card" style="max-width:640px;margin:30px auto;text-align:left;">' +
::HTALINE::    (esNavegador() ? '<p class="crit" style="margin-top:0;">&#9679; Est&aacute;s en el NAVEGADOR: cierra esta ventana y usa VINADER.bat del pendrive (la app de verdad).<\/p>' : '') +
::HTALINE::        '<p class="big" style="margin-top:0;">Esta memoria USB desea <b>analizar los componentes<\/b> de este equipo (PC, laptop o all-in-one).<\/p>' +
::HTALINE::        '<p>Se leer&aacute;: procesador, memoria RAM, discos y su estado de salud, bater&iacute;a, placa base, BIOS, tarjetas de video, unidades y sistema operativo.<\/p>' +
::HTALINE::        '<p class="meta">&bull; No se instala nada en el equipo.<br/>&bull; Solo se lee informaci&oacute;n, no se modifica el sistema.<br/>&bull; El informe se guarda en la propia memoria USB, en la carpeta del equipo.<\/p>' +
::HTALINE::        '<p style="margin-top:20px;">&iquest;Permitir el an&aacute;lisis?<\/p>' +
::HTALINE::        '<button class="btn btn-ok" onclick="viewScan();">S&iacute;, analizar este equipo<\/button>' +
::HTALINE::        '<button class="btn btn-no" onclick="viewCancel();">No permitir<\/button>' +
::HTALINE::        '<div class="count" id="cuenta">30<\/div>' +
::HTALINE::        '<div class="meta">El an&aacute;lisis comenzar&aacute; <b>autom&aacute;ticamente<\/b> en <span id="cuentaTxt">30<\/span> segundos ' +
::HTALINE::        '(modo desatendido: por si el equipo est&aacute; congelado o sin nadie para aceptar).<\/div>' +
::HTALINE::        '<button class="btn btn-no" style="margin-top:10px;" onclick="detenerCuenta(true);">Detener cuenta autom&aacute;tica<\/button>' +
::HTALINE::        '<p class="nota" style="margin-top:14px;">Primera vez en esta PC? <button class="btn btn-warn" style="padding:7px 14px;font-size:12px;" onclick="instalarAutoEnPC();">&#9889; Instalar autoejecuci&oacute;n (una sola vez por PC)<\/button><br/>Con esto, en las pr&oacute;ximas visitas la app se abrir&aacute; sola al conectar el pendrive.<\/p>' +
::HTALINE::      '<\/div>' +
::HTALINE::    '<\/div>'
::HTALINE::  );
::HTALINE::}
::HTALINE::
::HTALINE::var timerId = null;
::HTALINE::
::HTALINE::function iniciarCuenta() {
::HTALINE::  var n = 30;
::HTALINE::  function pinta() {
::HTALINE::    var el = document.getElementById('cuenta');
::HTALINE::    var elTxt = document.getElementById('cuentaTxt');
::HTALINE::    if (el) el.innerHTML = n;
::HTALINE::    if (elTxt) elTxt.innerHTML = n;
::HTALINE::  }
::HTALINE::  pinta();
::HTALINE::  timerId = setInterval(function() {
::HTALINE::    n--;
::HTALINE::    pinta();
::HTALINE::    if (n <= 0) { detenerCuenta(false); viewScan(); }
::HTALINE::  }, 1000);
::HTALINE::}
::HTALINE::
::HTALINE::function detenerCuenta(aviso) {
::HTALINE::  if (timerId) { clearInterval(timerId); timerId = null; }
::HTALINE::  var el = document.getElementById('cuenta');
::HTALINE::  if (el) el.innerHTML = '&infin;';
::HTALINE::  var elTxt = document.getElementById('cuentaTxt');
::HTALINE::  if (elTxt) elTxt.parentNode.innerHTML = 'cuenta autom&aacute;tica <b>detenida<\/b>';
::HTALINE::  if (aviso) {
::HTALINE::    var av = document.createElement('div');
::HTALINE::    av.className = 'nota';
::HTALINE::    av.style.color = '#4ade80';
::HTALINE::    av.innerHTML = 'Cuenta autom&aacute;tica detenida. No se har&aacute; nada hasta que pulses un bot&oacute;n.';
::HTALINE::    var d = el ? el.parentNode : document.getElementById('app');
::HTALINE::    if (d) d.appendChild(av);
::HTALINE::  }
::HTALINE::}
::HTALINE::
::HTALINE::function instalarAutoEnPC() {
::HTALINE::  try {
::HTALINE::    var sh = new ActiveXObject('Shell.Application');
::HTALINE::    sh.ShellExecute('"' + baseDir() + '\\Instalar-Autoejecucion.bat"', '', baseDir(), 'runas', 1);
::HTALINE::  } catch (e) { alert('No se pudo iniciar el instalador: ' + e.message); }
::HTALINE::}
::HTALINE::
::HTALINE::function viewCancel() {
::HTALINE::  detenerCuenta(false);
::HTALINE::  show('<div class="centro"><h1>An&aacute;lisis cancelado<\/h1><p class="sub">No se ley&oacute; ninguna informaci&oacute;n del equipo.<\/p><\/div>');
::HTALINE::  setTimeout(function() { window.close(); }, 2500);
::HTALINE::}
::HTALINE::
::HTALINE::function viewScan() {
::HTALINE::  detenerCuenta(false);
::HTALINE::  show('<div class="centro"><h1>Analizando componentes...<\/h1><p class="spinner">&#9696; Leyendo informaci&oacute;n del hardware, un momento...<\/p><\/div>');
::HTALINE::  setTimeout(doScan, 150);
::HTALINE::}
::HTALINE::
::HTALINE::function viewSettings(msg, msgCls) {
::HTALINE::  var t = '';
::HTALINE::  t += '<h1>VINADER COMPUTACI&Oacute;N<\/h1><div class="sub">Configuraci&oacute;n &mdash; se guarda en la memoria USB (vinader_config.json)<\/div>';
::HTALINE::  if (msg) t += '<p class="' + (msgCls || 'okmsg') + '">' + msg + '<\/p>';
::HTALINE::  t += '<div class="card" style="max-width:720px;">';
::HTALINE::  t += '<h2>Informe<\/h2>';
::HTALINE::  t += '<label class="field">Nombre del t&eacute;cnico (aparece en el informe)<\/label>';
::HTALINE::  t += '<input type="text" id="f_tecnico" value="' + esc(CFG.tecnico) + '" />';
::HTALINE::  t += '<h2>Modo 100% autom&aacute;tico<\/h2>';
::HTALINE::  t += '<input type="checkbox" id="f_auto"' + (CFG.auto !== '0' ? ' checked' : '') + ' /> ';
::HTALINE::  t += '<span class="meta">Al terminar el an&aacute;lisis, generar el Word autom&aacute;ticamente en la memoria USB, sin pulsar ning&uacute;n bot&oacute;n.<\/span>';
::HTALINE::  t += '<button class="btn btn-ok" onclick="saveSettings();">Guardar configuraci&oacute;n<\/button>';
::HTALINE::  t += '<button class="btn btn-no" onclick="backFromSettings();">Volver<\/button>';
::HTALINE::  t += '<\/div>';
::HTALINE::  show(t);
::HTALINE::}
::HTALINE::
::HTALINE::function saveSettings() {
::HTALINE::  CFG.tecnico  = document.getElementById('f_tecnico').value;
::HTALINE::  CFG.auto = document.getElementById('f_auto').checked ? '1' : '0';
::HTALINE::  try { saveCfg(); viewSettings('Configuraci&oacute;n guardada en la memoria USB.', 'okmsg'); }
::HTALINE::  catch (e) { viewSettings('No se pudo guardar: ' + esc(e.message), 'errmsg'); }
::HTALINE::}
::HTALINE::
::HTALINE::function backFromSettings() {
::HTALINE::  if (REP) viewResults(); else viewWelcome();
::HTALINE::}
::HTALINE::
::HTALINE::// ---------------- analisis del hardware ----------------
::HTALINE::
::HTALINE::function doScan() {
::HTALINE::  dbgLog('doScan iniciado (auto=' + CFG.auto + ')');
::HTALINE::  if (esNavegador()) { show(htmlNavegador()); return; }
::HTALINE::  ERRORES = [];
::HTALINE::  REP = null;
::HTALINE::  try { doScanCore(); }
::HTALINE::  catch (eScan) {
::HTALINE::    logErr('Analisis general', (eScan && eScan.message) ? eScan.message : String(eScan));
::HTALINE::    REP = { items: [], meta: {}, fecha: new Date(), lastFile: '' };
::HTALINE::    viewResults();
::HTALINE::    programarAuto();
::HTALINE::  }
::HTALINE::}
::HTALINE::
::HTALINE::function programarAuto() {
::HTALINE::  dbgLog('programarAuto: auto=' + CFG.auto + ' REP=' + (REP ? 'si' : 'no'));
::HTALINE::  if (CFG.auto === '0') return;
::HTALINE::  setTimeout(function() {
::HTALINE::    if (!REP) return;
::HTALINE::    generarWord(true);
::HTALINE::  }, 2000);
::HTALINE::}
::HTALINE::
::HTALINE::function doScanCore() {
::HTALINE::  var items = [];   // {s:seccion, n:nombre, d:detalle, e:'OK'|'ATENCION'|'CRITICO', no:nota}
::HTALINE::  var meta = {};
::HTALINE::
::HTALINE::  function push(s, n, d, e, no, sal) { items.push({ s:s, n:n, d:d, e:e, no:(no || ''), sal:(sal === undefined ? null : sal) }); }
::HTALINE::
::HTALINE::  // --- Equipo / Sistema ---
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_ComputerSystem', function(c) {
::HTALINE::    meta.equipo = c.Name;
::HTALINE::    meta.fab = (c.Manufacturer || '') + ' ' + (c.Model || '');
::HTALINE::    meta.usuario = c.UserName || '';
::HTALINE::  });
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_OperatingSystem', function(o) {
::HTALINE::    meta.os = o.Caption;
::HTALINE::    meta.osVer = o.Version;
::HTALINE::    meta.install = wmiDate(o.InstallDate);
::HTALINE::    meta.boot = wmiDate(o.LastBootUpTime);
::HTALINE::  });
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_BIOS', function(b) {
::HTALINE::    meta.snEquipo = b.SerialNumber || '';
::HTALINE::    meta.biosFab = b.Manufacturer || '';
::HTALINE::    meta.biosVer = b.SMBIOSBIOSVersion || '';
::HTALINE::    meta.biosFecha = wmiDate(b.ReleaseDate);
::HTALINE::    if (b.SMBIOSMajorVersion !== null) meta.biosSm = 'SMBIOS ' + b.SMBIOSMajorVersion + '.' + b.SMBIOSMinorVersion;
::HTALINE::  });
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_BaseBoard', function(bb) {
::HTALINE::    meta.mbFab = bb.Manufacturer || '';
::HTALINE::    meta.mbProd = bb.Product || '';
::HTALINE::    meta.mbVer = bb.Version || '';
::HTALINE::    meta.mbSn = bb.SerialNumber || '';
::HTALINE::  });
::HTALINE::
::HTALINE::  // --- Procesador ---
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_Processor', function(c) {
::HTALINE::    meta.socket = c.SocketDesignation || '';
::HTALINE::    var est = 'OK', nota = '';
::HTALINE::    if (c.LoadPercentage !== null && c.LoadPercentage > 90) {
::HTALINE::      est = 'ATENCION'; nota = 'Uso actual muy alto (' + c.LoadPercentage + '%)';
::HTALINE::    }
::HTALINE::    push('Procesador', c.Name || 'CPU',
::HTALINE::         (c.NumberOfCores || '?') + ' n&uacute;cleos / ' + (c.NumberOfLogicalProcessors || '?') + ' hilos &middot; ' + ghz(c.MaxClockSpeed) + ' GHz',
::HTALINE::         est, nota, (est === 'OK' ? 100 : 70));
::HTALINE::  });
::HTALINE::
::HTALINE::  // --- Placa base / BIOS (datos completos) ---
::HTALINE::  var mbDet = [];
::HTALINE::  if (tr(meta.mbFab)) mbDet.push('Fabricante: ' + esc(meta.mbFab));
::HTALINE::  if (tr(meta.mbProd)) mbDet.push('Modelo: ' + esc(meta.mbProd));
::HTALINE::  if (tr(meta.mbVer)) mbDet.push('Versi&oacute;n: ' + esc(meta.mbVer));
::HTALINE::  if (tr(meta.mbSn)) mbDet.push('S/N: ' + esc(meta.mbSn));
::HTALINE::  if (tr(meta.socket)) mbDet.push('Socket CPU: ' + esc(meta.socket));
::HTALINE::  push('Placa base', ((meta.mbFab || '') + ' ' + (meta.mbProd || '')).replace(/^\s+|\s+$/g, '') || 'Placa base',
::HTALINE::       mbDet.join(' &middot; ') || 'No se pudo leer', 'OK', '', 100);
::HTALINE::  var biosDet = [];
::HTALINE::  if (tr(meta.biosFab)) biosDet.push('Fabricante: ' + esc(meta.biosFab));
::HTALINE::  if (tr(meta.biosVer)) biosDet.push('Versi&oacute;n: ' + esc(meta.biosVer));
::HTALINE::  if (tr(meta.biosFecha)) biosDet.push('Fecha: ' + esc(meta.biosFecha));
::HTALINE::  if (meta.biosSm) biosDet.push(meta.biosSm);
::HTALINE::  biosDet.push('S/N del equipo: ' + (esc(meta.snEquipo) || '&mdash;'));
::HTALINE::  push('Placa base', 'BIOS / Firmware', biosDet.join(' &middot; '), 'OK', '', 100);
::HTALINE::
::HTALINE::  // --- Memoria RAM ---
::HTALINE::  var ramCount = 0, ramGB = 0, speeds = {};
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_PhysicalMemory', function(r) {
::HTALINE::    ramCount++;
::HTALINE::    var cap = parseFloat(r.Capacity);
::HTALINE::    if (!isNaN(cap)) ramGB += cap;
::HTALINE::    var tipo = ramTypeName((r.SMBIOSMemoryType > 0) ? r.SMBIOSMemoryType : r.MemoryType);
::HTALINE::    var ff = RAM_FF[String(r.FormFactor)] || ('Form factor ' + r.FormFactor);
::HTALINE::    var sp = (r.Speed === null) ? '?' : String(r.Speed);
::HTALINE::    var cc = (r.ConfiguredClockSpeed === null) ? '?' : String(r.ConfiguredClockSpeed);
::HTALINE::    speeds[sp] = 1;
::HTALINE::    var det = fmtGB(cap) + ' ' + tipo + ' (' + ff + ')';
::HTALINE::    det += ' &middot; Velocidad: ' + sp + ' MHz';
::HTALINE::    if (cc !== '?' && cc !== sp) det += ' (configurada a ' + cc + ' MHz)';
::HTALINE::    det += ' &middot; Fabricante: ' + (tr(r.Manufacturer) || '&mdash;');
::HTALINE::    det += ' &middot; N&ordm; parte: ' + (tr(r.PartNumber) || '&mdash;');
::HTALINE::    var volt = '';
::HTALINE::    if (r.ConfiguredVoltage > 0) volt = ' &middot; Voltaje: ' + r.ConfiguredVoltage + ' mV';
::HTALINE::    push('Memoria RAM',
::HTALINE::         (r.DeviceLocator || ('M&oacute;dulo ' + ramCount)) + (r.BankLabel ? ' [' + r.BankLabel + ']' : ''),
::HTALINE::         det, 'OK', 'S/N: ' + (tr(r.SerialNumber) || '&mdash;') + volt, 100);
::HTALINE::  });
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_PhysicalMemoryArray', function(a) {
::HTALINE::    var det = 'Ocupadas ' + ramCount + ' de ' + (a.MemoryDevices !== null ? a.MemoryDevices : '?') + ' ranuras';
::HTALINE::    var mx = parseFloat(a.MaxCapacityEx || a.MaxCapacity);
::HTALINE::    if (!isNaN(mx) && mx > 0 && mx < 1000000000) det += ' &middot; M&aacute;ximo soportado: ' + fmtGB(mx * 1024);
::HTALINE::    var nota = '';
::HTALINE::    if (ramCount > 0 && a.MemoryDevices !== null && ramCount < a.MemoryDevices) nota = 'Hay espacio para ampliar';
::HTALINE::    else if (a.MemoryDevices !== null && ramCount === a.MemoryDevices) nota = 'Todas las ranuras ocupadas';
::HTALINE::    push('Memoria RAM', 'Ranuras de memoria', det, 'OK', nota, 100);
::HTALINE::  });
::HTALINE::  if (objKeys(speeds).length > 1) {
::HTALINE::    push('Memoria RAM', 'Velocidades mixtas',
::HTALINE::         'M&oacute;dulos con velocidades distintas (' + objKeys(speeds).join(', ') + ' MHz)',
::HTALINE::         'ATENCION', 'El sistema puede trabajar a la velocidad del m&oacute;dulo m&aacute;s lento', 80);
::HTALINE::  }
::HTALINE::  meta.ramTotal = fmtGB(ramGB);
::HTALINE::
::HTALINE::  // --- Discos fisicos ---
::HTALINE::  var fisicos = [];
::HTALINE::  each('root\\microsoft\\windows\\storage', 'SELECT * FROM MSFT_PhysicalDisk', function(p) { fisicos.push(p); });
::HTALINE::  function fisicoDe(idx) {
::HTALINE::    for (var i = 0; i < fisicos.length; i++) if (parseInt(fisicos[i].DeviceId, 10) === idx) return fisicos[i];
::HTALINE::    return null;
::HTALINE::  }
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_DiskDrive', function(d) {
::HTALINE::    var est = (String(d.Status) === 'OK') ? 'OK' : 'CRITICO';
::HTALINE::    var p = fisicoDe(parseInt(d.Index, 10));
::HTALINE::    var det = fmtGB(d.Size);
::HTALINE::    det += ' &middot; Interfaz: ' + (d.InterfaceType || '&mdash;');
::HTALINE::    if (tr(d.FirmwareRevision) !== '') det += ' &middot; Firmware: ' + esc(tr(d.FirmwareRevision));
::HTALINE::    if (d.BytesPerSector > 0) det += ' &middot; Sector: ' + d.BytesPerSector + ' B';
::HTALINE::    var sal = (est === 'OK') ? 100 : 15;
::HTALINE::    if (p) {
::HTALINE::      var mt = parseInt(p.MediaType, 10);
::HTALINE::      var tipo = (mt === 4) ? 'SSD' : (mt === 3 ? 'HDD (magnetico)' : (mt === 5 ? 'SCM' : 'no reportado'));
::HTALINE::      var bt = DISK_BUS[String(p.BusType)] || ('Bus ' + p.BusType);
::HTALINE::      det += ' &middot; Tipo: ' + tipo + ' &middot; Bus: ' + bt;
::HTALINE::      var hs = parseInt(p.HealthStatus, 10);
::HTALINE::      if (hs === 1) { est = 'ATENCION'; sal = 60; }
::HTALINE::      else if (hs >= 2) { est = 'CRITICO'; sal = 15; }
::HTALINE::      var ops = toJsArr(p.OperationalStatus).join(', ');
::HTALINE::      if (ops && ops !== '0') det += ' &middot; Estado oper.: ' + ops;
::HTALINE::      if (p.Temperature !== null && p.Temperature > 0) {
::HTALINE::        var tDisk = Math.round(p.Temperature / 10 - 273.15);
::HTALINE::        det += ' &middot; Temp: ' + tDisk + ' &deg;C';
::HTALINE::        if (tDisk > 60 && est === 'OK') { est = 'ATENCION'; sal = 70; }
::HTALINE::      }
::HTALINE::      if (hs === 0) sal = Math.max(sal, 100);
::HTALINE::    }
::HTALINE::    if (d.Partitions > 0) det += ' &middot; Particiones: ' + d.Partitions;
::HTALINE::    var nota = 'S/N: ' + (tr(d.SerialNumber) || '&mdash;') + ' &middot; Estado SMART: ' + d.Status;
::HTALINE::    if (p) nota += ' &middot; Salud: ' + (parseInt(p.HealthStatus,10) === 0 ? 'correcta' : (parseInt(p.HealthStatus,10) === 1 ? 'advertencia' : 'degradada'));
::HTALINE::    push('Disco', d.Model || 'Disco', det, est, nota, sal);
::HTALINE::  });
::HTALINE::
::HTALINE::  // --- Unidades logicas (espacio libre) ---
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_LogicalDisk WHERE DriveType = 3', function(l) {
::HTALINE::    var pct = (l.Size > 0) ? Math.round(l.FreeSpace * 100 / l.Size) : 0;
::HTALINE::    var est = (pct < 5) ? 'CRITICO' : (pct < 10 ? 'ATENCION' : 'OK');
::HTALINE::    push('Unidad', l.DeviceID,
::HTALINE::         'Total ' + fmtGB(l.Size) + ' &middot; Libre ' + fmtGB(l.FreeSpace) + ' (' + pct + '%)',
::HTALINE::         est, (est === 'OK') ? '' : 'Poco espacio libre: puede afectar el rendimiento y las actualizaciones', Math.min(pct, 100));
::HTALINE::  });
::HTALINE::
::HTALINE::  // --- Video / Pantalla ---
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_VideoController', function(g) {
::HTALINE::    var det = 'VRAM aprox ' + (g.AdapterRAM > 0 ? fmtGB(g.AdapterRAM) : '?') + ' &middot; Driver ' + (g.DriverVersion || '&mdash;');
::HTALINE::    if (g.CurrentHorizontalResolution > 0) {
::HTALINE::      det += ' &middot; Resoluci&oacute;n: ' + g.CurrentHorizontalResolution + 'x' + g.CurrentVerticalResolution;
::HTALINE::      if (g.CurrentRefreshRate > 0) det += ' @ ' + g.CurrentRefreshRate + ' Hz';
::HTALINE::    }
::HTALINE::    if (g.VideoModeDescription) det += ' &middot; Modo: ' + esc(tr(g.VideoModeDescription));
::HTALINE::    if (g.VideoProcessor) det += ' &middot; Chip: ' + esc(tr(g.VideoProcessor));
::HTALINE::    push('Video / Pantalla', g.Name || 'Adaptador de video', det, 'OK', '', 100);
::HTALINE::  });
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_DesktopMonitor', function(mo) {
::HTALINE::    var det = '';
::HTALINE::    if (mo.ScreenWidth > 0) det = mo.ScreenWidth + 'x' + mo.ScreenHeight + ' px &middot; ';
::HTALINE::    det += 'Tipo: ' + (mo.MonitorType || '&mdash;') + ' &middot; Fab: ' + (mo.MonitorManufacturer || '&mdash;');
::HTALINE::    push('Video / Pantalla', 'Monitor: ' + (mo.Name || '&mdash;'), det, 'OK', '', 100);
::HTALINE::  });
::HTALINE::
::HTALINE::  // --- Bateria ---
::HTALINE::  var tieneBateria = false;
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_Battery', function(b) {
::HTALINE::    tieneBateria = true;
::HTALINE::    var est = 'OK', nota = '';
::HTALINE::    if (b.EstimatedChargeRemaining !== null && b.EstimatedChargeRemaining < 25) {
::HTALINE::      est = (b.EstimatedChargeRemaining < 10) ? 'CRITICO' : 'ATENCION';
::HTALINE::      nota = 'Carga actual ' + b.EstimatedChargeRemaining + '%';
::HTALINE::    }
::HTALINE::    var st = { 1: 'En uso (bater&iacute;a)', 2: 'Conectada a la corriente' }[String(b.BatteryStatus)] || ('C&oacute;digo ' + b.BatteryStatus);
::HTALINE::    var det = st;
::HTALINE::    if (b.EstimatedChargeRemaining !== null) det += ' &middot; Carga ' + b.EstimatedChargeRemaining + '%';
::HTALINE::    if (b.Chemistry != null && b.Chemistry > 0) det += ' &middot; Qu&iacute;mica: ' + (BATT_CHEM[String(b.Chemistry)] || ('C&oacute;digo ' + b.Chemistry));
::HTALINE::    if (b.DesignVoltage > 0) det += ' &middot; Voltaje dise&ntilde;o: ' + (b.DesignVoltage / 1000) + ' V';
::HTALINE::    if (b.EstimatedRunTime != null && b.EstimatedRunTime > 0 && b.EstimatedRunTime < 71582788) det += ' &middot; Autonom&iacute;a estimada: ' + Math.floor(b.EstimatedRunTime / 60) + ' h ' + (b.EstimatedRunTime % 60) + ' min';
::HTALINE::    push('Bateria', tr(b.Name) || 'Bater&iacute;a', det, est, nota,
::HTALINE::         (b.EstimatedChargeRemaining !== null ? Math.min(b.EstimatedChargeRemaining, 100) : null));
::HTALINE::  });
::HTALINE::  // consumo / voltaje en vivo (root\wmi BatteryStatus)
::HTALINE::  var bsTomado = false;
::HTALINE::  each('root\\wmi', 'SELECT * FROM BatteryStatus', function(bs) {
::HTALINE::    if (bsTomado) return;
::HTALINE::    bsTomado = true;
::HTALINE::    var det = [];
::HTALINE::    if (bs.Voltage > 0) det.push('Voltaje actual: ' + (bs.Voltage / 1000) + ' V');
::HTALINE::    if (bs.Charging) { if (bs.ChargeRate > 0) det.push('Cargando a: ' + (bs.ChargeRate / 1000) + ' W'); else det.push('Cargando'); }
::HTALINE::    else if (bs.Discharging && bs.DischargeRate > 0) det.push('Consumo: ' + (bs.DischargeRate / 1000) + ' W');
::HTALINE::    if (bs.Temperature > 0) {
::HTALINE::      var tBat = Math.round(bs.Temperature / 10 - 273.15);
::HTALINE::      det.push('Temp: ' + tBat + ' &deg;C');
::HTALINE::    }
::HTALINE::    if (det.length) push('Enchufe / Alimentacion', 'Lectura en vivo (bateria)', det.join(' &middot; '), 'OK', '', 100);
::HTALINE::  });
::HTALINE::  var design = 0, full = 0;
::HTALINE::  each('root\\wmi', 'SELECT * FROM BatteryStaticData', function(s) {
::HTALINE::    if (!design) {
::HTALINE::      design = s.DesignCapacity;
::HTALINE::      var det2 = [];
::HTALINE::      if (tr(s.DeviceName)) det2.push('Modelo: ' + esc(tr(s.DeviceName)));
::HTALINE::      if (tr(s.ManufactureName)) det2.push('Fabricante: ' + esc(tr(s.ManufactureName)));
::HTALINE::      if (tr(s.SerialNumber)) det2.push('S/N: ' + esc(tr(s.SerialNumber)));
::HTALINE::      if (s.DeviceChemistry != null) det2.push('Qu&iacute;mica: ' + (BATT_CHEM[String(s.DeviceChemistry)] || ('C&oacute;digo ' + s.DeviceChemistry)));
::HTALINE::      if (s.DesignVoltage > 0) det2.push('Voltaje dise&ntilde;o: ' + (s.DesignVoltage / 1000) + ' V');
::HTALINE::      if (s.ManufactureDate) det2.push('Fabricada: ' + esc(wmiDate(s.ManufactureDate)));
::HTALINE::      push('Bateria', 'Identificaci&oacute;n de la bater&iacute;a', det2.join(' &middot; '), 'OK', '', 100);
::HTALINE::    }
::HTALINE::  });
::HTALINE::  each('root\\wmi', 'SELECT * FROM BatteryFullChargedCapacity', function(s) { if (!full) full = s.FullChargedCapacity; });
::HTALINE::  if (tieneBateria && design > 0 && full > 0) {
::HTALINE::    var wear = Math.round((1 - full / design) * 100);
::HTALINE::    var est2 = (wear > 40) ? 'CRITICO' : (wear > 20 ? 'ATENCION' : 'OK');
::HTALINE::    push('Bateria', 'Salud de la bater&iacute;a',
::HTALINE::         'Capacidad de dise&ntilde;o ' + design + ' mWh &middot; Carga plena actual ' + full + ' mWh',
::HTALINE::         est2, 'Desgaste estimado: ' + wear + '%' + (est2 !== 'OK' ? ' &mdash; conviene evaluar reemplazo' : ''),
::HTALINE::         Math.max(0, 100 - wear));
::HTALINE::  } else if (tieneBateria) {
::HTALINE::    push('Bateria', 'Salud de la bater&iacute;a', 'Este equipo no reporta capacidad de dise&ntilde;o/carga plena', 'OK', 'No se pudo estimar el desgaste', null);
::HTALINE::  }
::HTALINE::
::HTALINE::  // --- Enchufe / fuente de poder ---
::HTALINE::  var psCount = 0;
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_PowerSupply', function(ps) {
::HTALINE::    psCount++;
::HTALINE::    var det = [];
::HTALINE::    if (ps.Name) det.push('Nombre: ' + esc(tr(ps.Name)));
::HTALINE::    if (ps.Manufacturer) det.push('Fab: ' + esc(tr(ps.Manufacturer)));
::HTALINE::    if (ps.TotalOutputPower > 0) det.push('Potencia total: ' + ps.TotalOutputPower + ' W');
::HTALINE::    else {
::HTALINE::      var pw = parseFloat(ps.Wattage);
::HTALINE::      if (!isNaN(pw) && pw > 0) det.push('Potencia: ' + pw + ' W');
::HTALINE::    }
::HTALINE::    if (ps.PartNumber) det.push('N&ordm; parte: ' + esc(tr(ps.PartNumber)));
::HTALINE::    if (ps.SerialNumber) det.push('S/N: ' + esc(tr(ps.SerialNumber)));
::HTALINE::    push('Enchufe / Alimentacion', 'Fuente de poder', det.join(' &middot; ') || 'Detectada', 'OK', '', 100);
::HTALINE::  });
::HTALINE::  if (!tieneBateria && psCount === 0) {
::HTALINE::    push('Enchufe / Alimentacion', 'Fuente de poder',
::HTALINE::         'Equipo de escritorio: alimentaci&oacute;n por fuente interna (sin bater&iacute;a reportada). ' +
::HTALINE::         'La potencia exacta de la fuente depende del fabricante y Windows no siempre la reporta.',
::HTALINE::         'OK', '', 100);
::HTALINE::  }
::HTALINE::
::HTALINE::  // --- Red ---
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_NetworkAdapter WHERE PhysicalAdapter = TRUE', function(n) {
::HTALINE::    if (n.MACAddress === null) return;
::HTALINE::    push('Red', n.Name || 'Adaptador', 'MAC: ' + n.MACAddress, 'OK', '', 100);
::HTALINE::  });
::HTALINE::
::HTALINE::  // --- Temperaturas (si el equipo lo permite) ---
::HTALINE::  each('root\\cimv2', 'SELECT * FROM Win32_PerfFormattedData_Counters_ThermalZoneInformation', function(ti) {
::HTALINE::    if (ti.Temperature === null || ti.Temperature <= 0) return;
::HTALINE::    var cCpu = Math.round(ti.Temperature / 10 - 273.15);
::HTALINE::    var est = (cCpu > 85) ? 'CRITICO' : (cCpu > 75 ? 'ATENCION' : 'OK');
::HTALINE::    var sal = (cCpu > 85) ? 30 : (cCpu > 75 ? 60 : 100);
::HTALINE::    push('Temperatura', 'CPU / Zona t&eacute;rmica', cCpu + ' &deg;C', est, (est === 'OK') ? '' : 'Temperatura elevada', sal);
::HTALINE::  });
::HTALINE::  each('root\\wmi', 'SELECT * FROM MSAcpi_ThermalZoneTemperature', function(tz) {
::HTALINE::    var c = Math.round((tz.CurrentTemperature / 10 - 273.15) * 10) / 10;
::HTALINE::    var ci = Math.round(c);
::HTALINE::    var est = (ci > 85) ? 'CRITICO' : (ci > 75 ? 'ATENCION' : 'OK');
::HTALINE::    var sal = (ci > 85) ? 30 : (ci > 75 ? 60 : 100);
::HTALINE::    push('Temperatura', tz.InstanceName || 'Zona t&eacute;rmica', c + ' &deg;C', est, (est === 'OK') ? '' : 'Temperatura elevada', sal);
::HTALINE::  });
::HTALINE::
::HTALINE::  REP = { items: items, meta: meta, fecha: new Date(), lastFile: '' };
::HTALINE::  dbgLog('scan OK: items=' + items.length + ' equipo=' + meta.equipo);
::HTALINE::  viewResults();
::HTALINE::  programarAuto();
::HTALINE::}
::HTALINE::
::HTALINE::function worstStatus(items) {
::HTALINE::  var w = 'OK';
::HTALINE::  for (var i = 0; i < items.length; i++) {
::HTALINE::    if (items[i].e === 'CRITICO') return 'CRITICO';
::HTALINE::    if (items[i].e === 'ATENCION') w = 'ATENCION';
::HTALINE::  }
::HTALINE::  return w;
::HTALINE::}
::HTALINE::
::HTALINE::function saludGeneral(items) {
::HTALINE::  var min = null;
::HTALINE::  for (var i = 0; i < items.length; i++) {
::HTALINE::    var v = items[i].sal;
::HTALINE::    if (v !== null && v !== undefined && !isNaN(v)) {
::HTALINE::      if (min === null || v < min) min = v;
::HTALINE::    }
::HTALINE::  }
::HTALINE::  return min;
::HTALINE::}
::HTALINE::
::HTALINE::function estadoHtml(e) {
::HTALINE::  if (e === 'CRITICO') return '<span class="crit">&#9679; CR&Iacute;TICO<\/span>';
::HTALINE::  if (e === 'ATENCION') return '<span class="warn">&#9679; ATENCI&Oacute;N<\/span>';
::HTALINE::  return '<span class="ok">&#9679; OK<\/span>';
::HTALINE::}
::HTALINE::
::HTALINE::function uptimeTxt() {
::HTALINE::  if (!REP.meta.boot) return '&mdash;';
::HTALINE::  var b = REP.meta.boot.replace(/[-:]/g, '').replace(' ', '');
::HTALINE::  if (b.length < 12) return '&mdash;';
::HTALINE::  var bd = new Date(
::HTALINE::    parseInt(b.substr(0,4),10), parseInt(b.substr(4,2),10)-1, parseInt(b.substr(6,2),10),
::HTALINE::    parseInt(b.substr(8,10).substr(0,2),10), parseInt(b.substr(10,2),10));
::HTALINE::  var mins = Math.max(0, Math.round((new Date() - bd) / 60000));
::HTALINE::  return Math.floor(mins / 60) + ' h ' + (mins % 60) + ' min';
::HTALINE::}
::HTALINE::
::HTALINE::function viewResults() {
::HTALINE::  var items = REP.items, meta = REP.meta;
::HTALINE::  var worst = worstStatus(items);
::HTALINE::  var destacados = [];
::HTALINE::  for (var i = 0; i < items.length; i++) if (items[i].e !== 'OK') destacados.push(items[i]);
::HTALINE::
::HTALINE::  var t = '';
::HTALINE::  t += '<h1>VINADER COMPUTACI&Oacute;N &mdash; Resultado del an&aacute;lisis<\/h1>';
::HTALINE::  t += '<div class="sub">Auditor&iacute;a portable v1.0<\/div>';
::HTALINE::
::HTALINE::  t += '<div class="card meta">';
::HTALINE::  var __salG = saludGeneral(items);
::HTALINE::  t += '<b>Salud general del sistema:<\/b> <b class="' + (worst === 'CRITICO' ? 'crit' : (worst === 'ATENCION' ? 'warn' : 'ok')) + '">' + (__salG !== null ? __salG + '%' : '&mdash;') + '<\/b> &nbsp;|&nbsp; ';
::HTALINE::  t += '<b>Equipo:<\/b> ' + esc(meta.equipo) + ' &nbsp;|&nbsp; <b>Modelo:<\/b> ' + esc(meta.fab) +
::HTALINE::       ' &nbsp;|&nbsp; <b>Usuario:<\/b> ' + esc(meta.usuario) + '<br/>';
::HTALINE::  t += '<b>Sistema:<\/b> ' + esc(meta.os) + ' (' + esc(meta.osVer) + ') &nbsp;|&nbsp; <b>RAM total:<\/b> ' + meta.ramTotal +
::HTALINE::       ' &nbsp;|&nbsp; <b>SO instalado:<\/b> ' + esc(meta.install) + ' &nbsp;|&nbsp; <b>Encendido desde:<\/b> ' + esc(meta.boot) + ' (' + uptimeTxt() + ')<br/>';
::HTALINE::  t += '<b>Fecha del an&aacute;lisis:<\/b> ' + REP.fecha.toLocaleString();
::HTALINE::  t += '<\/div>';
::HTALINE::
::HTALINE::  t += '<div class="card">';
::HTALINE::  t += '<h2 style="margin-top:0;">Diagn&oacute;stico general: ';
::HTALINE::  if (worst === 'CRITICO') t += '<span class="crit">REQUIERE ATENCI&Oacute;N URGENTE<\/span>';
::HTALINE::  else if (worst === 'ATENCION') t += '<span class="warn">REQUIERE REVISI&Oacute;N<\/span>';
::HTALINE::  else t += '<span class="ok">TODO EN ORDEN<\/span>';
::HTALINE::  t += '<\/h2>';
::HTALINE::
::HTALINE::  if (destacados.length) {
::HTALINE::    t += '<b>Lo m&aacute;s importante:<\/b><ul class="resumen">';
::HTALINE::    for (var d = 0; d < destacados.length; d++) {
::HTALINE::      t += '<li>' + estadoHtml(destacados[d].e) + ' <b>' + esc(destacados[d].n) + '<\/b> (' + esc(destacados[d].s) + '): ' + destacados[d].d + '. <i>' + destacados[d].no + '<\/i><\/li>';
::HTALINE::    }
::HTALINE::    t += '<\/ul>';
::HTALINE::  } else {
::HTALINE::    t += '<p class="ok">No se detectaron problemas relevantes en los componentes analizados.<\/p>';
::HTALINE::  }
::HTALINE::  t += '<\/div>';
::HTALINE::
::HTALINE::  if (ERRORES.length) {
::HTALINE::    t += '<div class="card">';
::HTALINE::    t += '<h2 style="margin-top:0;"><span class="crit">Errores registrados durante el proceso (' + ERRORES.length + ')<\/span><\/h2>';
::HTALINE::    t += '<ul class="resumen">';
::HTALINE::    for (var er = 0; er < ERRORES.length; er++) {
::HTALINE::      t += '<li><b>' + esc(ERRORES[er].t) + '<\/b> &mdash; ' + esc(ERRORES[er].src) + ': ' + esc(ERRORES[er].msg) + '<\/li>';
::HTALINE::    }
::HTALINE::    t += '<\/ul><p class="nota">Este registro completo tambi&eacute;n se incluye al final del informe Word.<\/p><\/div>';
::HTALINE::  }
::HTALINE::
::HTALINE::  // detalle por seccion
::HTALINE::  var secciones = [];
::HTALINE::  for (var s = 0; s < items.length; s++) {
::HTALINE::    if (secciones.length === 0 || secciones[secciones.length-1] !== items[s].s) secciones.push(items[s].s);
::HTALINE::  }
::HTALINE::  t += '<div class="card">';
::HTALINE::  for (var x = 0; x < secciones.length; x++) {
::HTALINE::    var sec = secciones[x];
::HTALINE::    t += '<h3>' + esc(sec) + '<\/h3><table><tr><th style="width:22%;">Componente<\/th><th>Detalle<\/th><th style="width:12%;">Estado<\/th><th style="width:8%;">Salud<\/th><th style="width:20%;">Observaciones<\/th><\/tr>';
::HTALINE::    for (var y = 0; y < items.length; y++) {
::HTALINE::      if (items[y].s !== sec) continue;
::HTALINE::      var imp = (items[y].e !== 'OK');
::HTALINE::      t += '<tr' + (imp ? ' class="imp"' : '') + '><td><b>' + (imp ? '&#9733; ' : '') + esc(items[y].n) + '<\/b><\/td>' +
::HTALINE::           '<td>' + items[y].d + '<\/td>' +
::HTALINE::           '<td class="estado">' + estadoHtml(items[y].e) + '<\/td>' +
::HTALINE::           '<td>' + (items[y].sal !== null ? items[y].sal + '%' : '&mdash;') + '<\/td>' +
::HTALINE::           '<td><i>' + items[y].no + '<\/i><\/td><\/tr>';
::HTALINE::    }
::HTALINE::    t += '<\/table>';
::HTALINE::  }
::HTALINE::  t += '<\/div>';
::HTALINE::
::HTALINE::  t += '<div class="card">';
::HTALINE::  t += '<label class="field" style="margin-top:0;">Informe a nombre del t&eacute;cnico:<\/label>';
::HTALINE::  t += '<input type="text" id="tecnicoInline" value="' + esc(CFG.tecnico) + '" /> &nbsp; ';
::HTALINE::  t += '<input type="checkbox" id="alsoDesktop" /> <span class="meta">Guardar copia en el Escritorio de este equipo<\/span>';
::HTALINE::  t += '<div style="margin-top:14px;">';
::HTALINE::  t += '<button class="btn btn-ok" onclick="generarWord();">Generar informe Word<\/button>';
::HTALINE::  t += '<button class="btn btn-warn" onclick="viewSettings();">Configuraci&oacute;n<\/button>';
::HTALINE::  t += '<button class="btn btn-no" onclick="viewScan();">Volver a analizar<\/button>';
::HTALINE::  t += '<button class="btn btn-no" onclick="instalarAutoEnPC();">&#9889; Instalar autoejecuci&oacute;n en esta PC<\/button>';
::HTALINE::  t += '<\/div>';
::HTALINE::  t += '<\/div>';
::HTALINE::
::HTALINE::  show(t);
::HTALINE::}
::HTALINE::
::HTALINE::// ---------------- generacion del informe Word ----------------
::HTALINE::
::HTALINE::function saveText(path, text) {
::HTALINE::  var st = new ActiveXObject('ADODB.Stream');
::HTALINE::  st.Type = 2; st.Charset = 'utf-8'; st.Open();
::HTALINE::  st.WriteText(text);
::HTALINE::  st.SaveToFile(path, 2);
::HTALINE::  st.Close();
::HTALINE::}
::HTALINE::
::HTALINE::function estadoWord(e) {
::HTALINE::  if (e === 'CRITICO') return '<span class="crit">CRITICO<\/span>';
::HTALINE::  if (e === 'ATENCION') return '<span class="warn">ATENCION<\/span>';
::HTALINE::  return '<span class="ok">OK<\/span>';
::HTALINE::}
::HTALINE::
::HTALINE::function wordText(e) {
::HTALINE::  if (e === 'CRITICO') return 'CRITICO';
::HTALINE::  if (e === 'ATENCION') return 'ATENCION';
::HTALINE::  return 'OK';
::HTALINE::}
::HTALINE::
::HTALINE::function wordHtml() {
::HTALINE::  var items = REP.items, meta = REP.meta;
::HTALINE::  var worst = worstStatus(items);
::HTALINE::  var f = REP.fecha;
::HTALINE::  var veredicto = (worst === 'CRITICO') ? 'REQUIERE ATENCION URGENTE' :
::HTALINE::                  (worst === 'ATENCION') ? 'REQUIERE REVISION' : 'TODO EN ORDEN';
::HTALINE::  var tecnico = '';
::HTALINE::  var el = document.getElementById('tecnicoInline');
::HTALINE::  if (el) { tecnico = el.value; CFG.tecnico = tecnico; try { saveCfg(); } catch (e2) {} }
::HTALINE::
::HTALINE::  var h = '';
::HTALINE::  h += '<html xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:w="urn:schemas-microsoft-com:office:word" xmlns="http://www.w3.org/TR/REC-html40">';
::HTALINE::  h += '<head><meta charset="utf-8"><title>Informe de componentes<\/title>';
::HTALINE::  h += '<!--[if gte mso 9]><xml><w:WordDocument><w:View>Print<\/w:View><w:Zoom>100<\/w:Zoom><\/w:WordDocument><\/xml><![endif]-->';
::HTALINE::  h += '<style>';
::HTALINE::  h += '@page { size: 21cm 29.7cm; margin: 2cm; }';
::HTALINE::  h += 'body { font-family: Calibri, Arial; font-size: 11pt; color: #1a1a1a; }';
::HTALINE::  h += 'h1 { color: #0B3C5D; font-size: 20pt; margin: 0; }';
::HTALINE::  h += '.empresa { color: #0B3C5D; font-size: 22pt; font-weight: bold; letter-spacing: 2px; }';
::HTALINE::  h += '.empresa-sub { color: #666666; font-size: 10pt; }';
::HTALINE::  h += 'h2 { color: #0B3C5D; font-size: 14pt; border-bottom: 2px solid #0B3C5D; padding-bottom: 3px; margin-top: 22px; }';
::HTALINE::  h += 'h3 { color: #0B3C5D; font-size: 11pt; text-transform: uppercase; margin: 16px 0 4px 0; }';
::HTALINE::  h += 'table { border-collapse: collapse; width: 100%; font-size: 10pt; }';
::HTALINE::  h += 'th { background: #0B3C5D; color: #ffffff; border: 1px solid #7f9db9; padding: 4px 8px; text-align: left; }';
::HTALINE::  h += 'td { border: 1px solid #7f9db9; padding: 4px 8px; vertical-align: top; }';
::HTALINE::  h += '.ok { color: #1e7d32; font-weight: bold; }';
::HTALINE::  h += '.warn { color: #B26B00; font-weight: bold; }';
::HTALINE::  h += '.crit { color: #C00000; font-weight: bold; }';
::HTALINE::  h += '.hl { background: #FFF3CD; }';
::HTALINE::  h += '.veredicto-ok { color: #1e7d32; } .veredicto-warn { color: #B26B00; } .veredicto-crit { color: #C00000; }';
::HTALINE::  h += '.meta-tbl td { border: 0; padding: 2px 10px 2px 0; font-size: 10pt; }';
::HTALINE::  h += 'li { margin: 3px 0; }';
::HTALINE::  h += '.pie { color: #666666; font-size: 9pt; border-top: 1px solid #999999; margin-top: 26px; padding-top: 6px; }';
::HTALINE::  h += '<\/style><\/head><body>';
::HTALINE::
::HTALINE::  // encabezado
::HTALINE::  h += '<p class="empresa">VINADER COMPUTACI&Oacute;N<\/p>';
::HTALINE::  h += '<p class="empresa-sub">Servicio t&eacute;cnico &mdash; Informe de auditor&iacute;a de componentes<\/p>';
::HTALINE::  h += '<h1>Informe de estado del equipo<\/h1>';
::HTALINE::  h += '<p><b>Veredicto general: <span class="' + (worst==='CRITICO'?'veredicto-crit':(worst==='ATENCION'?'veredicto-warn':'veredicto-ok')) + '">' + veredicto + '<\/span><\/b>';
::HTALINE::  var __salG = saludGeneral(items);
::HTALINE::  h += ' &nbsp;&mdash;&nbsp; <b>Salud general del sistema: ' + (__salG !== null ? __salG + '%' : '&mdash;') + '<\/b><\/p>';
::HTALINE::
::HTALINE::  // datos generales
::HTALINE::  h += '<table class="meta-tbl">';
::HTALINE::  h += '<tr><td><b>Equipo:<\/b><\/td><td>' + esc(meta.equipo) + '<\/td><td><b>Fecha del an&aacute;lisis:<\/b><\/td><td>' + f.toLocaleString() + '<\/td><\/tr>';
::HTALINE::  h += '<tr><td><b>Fabricante / Modelo:<\/b><\/td><td>' + esc(meta.fab) + '<\/td><td><b>Sistema operativo:<\/b><\/td><td>' + esc(meta.os) + ' (' + esc(meta.osVer) + ')<\/td><\/tr>';
::HTALINE::  h += '<tr><td><b>Usuario:<\/b><\/td><td>' + esc(meta.usuario) + '<\/td><td><b>SO instalado el:<\/b><\/td><td>' + esc(meta.install) + '<\/td><\/tr>';
::HTALINE::  h += '<tr><td><b>Memoria RAM total:<\/b><\/td><td>' + meta.ramTotal + '<\/td><td><b>Encendido desde:<\/b><\/td><td>' + esc(meta.boot) + ' (' + uptimeTxt() + ')<\/td><\/tr>';
::HTALINE::  h += '<tr><td><b>T&eacute;cnico:<\/b><\/td><td>' + esc(tecnico || 'No indicado') + '<\/td><td><b>S/N del equipo:<\/b><\/td><td>' + esc(meta.snEquipo || '&mdash;') + '<\/td><\/tr>';
::HTALINE::  h += '<\/table>';
::HTALINE::
::HTALINE::  // destacados
::HTALINE::  var destacados = [];
::HTALINE::  for (var i = 0; i < items.length; i++) if (items[i].e !== 'OK') destacados.push(items[i]);
::HTALINE::
::HTALINE::  h += '<h2>Lo m&aacute;s importante (resumen destacado)<\/h2>';
::HTALINE::  if (destacados.length) {
::HTALINE::    h += '<ul>';
::HTALINE::    for (var d = 0; d < destacados.length; d++) {
::HTALINE::      h += '<li class="' + (destacados[d].e==='CRITICO'?'crit':'warn') + '">' +
::HTALINE::           '<b>' + esc(destacados[d].n) + '<\/b> (' + esc(destacados[d].s) + '): ' + destacados[d].d +
::HTALINE::           '. <i>' + destacados[d].no + '<\/i><\/li>';
::HTALINE::    }
::HTALINE::    h += '<\/ul>';
::HTALINE::  } else {
::HTALINE::    h += '<p class="ok">No se detectaron problemas relevantes en los componentes analizados.<\/p>';
::HTALINE::  }
::HTALINE::
::HTALINE::  // detalle por seccion
::HTALINE::  h += '<h2>Detalle completo de componentes<\/h2>';
::HTALINE::  h += '<p style="font-size:9pt; color:#666666;">Se muestra <b>toda<\/b> la informaci&oacute;n le&iacute;da. Las filas con fondo amarillo y &#9733; son los puntos que requieren atenci&oacute;n.<\/p>';
::HTALINE::  var secciones = [];
::HTALINE::  for (var s = 0; s < items.length; s++) {
::HTALINE::    if (secciones.length === 0 || secciones[secciones.length-1] !== items[s].s) secciones.push(items[s].s);
::HTALINE::  }
::HTALINE::  for (var x = 0; x < secciones.length; x++) {
::HTALINE::    var sec = secciones[x];
::HTALINE::    h += '<h3>' + esc(sec) + '<\/h3>';
::HTALINE::    h += '<table><tr><th style="width:20%;">Componente<\/th><th style="width:28%;">Detalle<\/th><th style="width:10%;">Estado<\/th><th style="width:8%;">Salud<\/th><th style="width:34%;">Observaciones<\/th><\/tr>';
::HTALINE::    for (var y = 0; y < items.length; y++) {
::HTALINE::      if (items[y].s !== sec) continue;
::HTALINE::      var imp = (items[y].e !== 'OK');
::HTALINE::      var cls = imp ? ' class="hl"' : '';
::HTALINE::      h += '<tr' + cls + '><td><b>' + (imp ? '&#9733; ' : '') + esc(items[y].n) + '<\/b><\/td>' +
::HTALINE::           '<td>' + items[y].d + '<\/td>' +
::HTALINE::           '<td>' + estadoWord(items[y].e) + '<\/td>' +
::HTALINE::           '<td>' + (items[y].sal !== null ? items[y].sal + '%' : '&mdash;') + '<\/td>' +
::HTALINE::           '<td><i>' + items[y].no + '<\/i><\/td><\/tr>';
::HTALINE::    }
::HTALINE::    h += '<\/table>';
::HTALINE::  }
::HTALINE::
::HTALINE::  h += '<h2>Registro de errores del an&aacute;lisis<\/h2>';
::HTALINE::  if (ERRORES.length) {
::HTALINE::    h += '<p>Se registraron <b>' + ERRORES.length + '<\/b> error(es) durante el proceso. Detalle t&eacute;cnico completo:<\/p>';
::HTALINE::    h += '<table><tr><th style="width:5%;">#<\/th><th style="width:13%;">Hora<\/th><th style="width:32%;">M&oacute;dulo / proceso<\/th><th>Descripci&oacute;n del error<\/th><\/tr>';
::HTALINE::    for (var z = 0; z < ERRORES.length; z++) {
::HTALINE::      h += '<tr><td>' + (z + 1) + '<\/td><td>' + esc(ERRORES[z].t) + '<\/td><td>' + esc(ERRORES[z].src) + '<\/td><td>' + esc(ERRORES[z].msg) + '<\/td><\/tr>';
::HTALINE::    }
::HTALINE::    h += '<\/table>';
::HTALINE::  } else {
::HTALINE::    h += '<p class="ok">No se registraron errores durante el an&aacute;lisis: todos los componentes se leyeron correctamente.<\/p>';
::HTALINE::  }
::HTALINE::
::HTALINE::  h += '<p class="pie">Informe generado autom&aacute;ticamente por la herramienta portable de auditor&iacute;a de Vinader Computaci&oacute;n. ' +
::HTALINE::       'La informaci&oacute;n fue le&iacute;da directamente del hardware mediante WMI el ' + f.toLocaleString() + '.<\/p>';
::HTALINE::  h += '<\/body><\/html>';
::HTALINE::  return h;
::HTALINE::}
::HTALINE::
::HTALINE::function sanitizeName(s) {
::HTALINE::  s = String(s).replace(/[\\\/:*?"<>|]/g, '_').replace(/\s+/g, ' ').replace(/^\s+|\s+$/g, '');
::HTALINE::  if (s.length > 60) s = s.substring(0, 60);
::HTALINE::  s = s.replace(/^\.+/, '_').replace(/\.+$/, '_');
::HTALINE::  return s || 'Equipo';
::HTALINE::}
::HTALINE::
::HTALINE::function generarWord(silencioso) {
::HTALINE::  dbgLog('generarWord silencioso=' + silencioso + ' REP=' + (REP ? 'si' : 'no'));
::HTALINE::  if (!REP) { alert('Primero realiza el analisis.'); return; }
::HTALINE::  if (esNavegador()) { show(htmlNavegador()); return; }
::HTALINE::  var f = REP.fecha;
::HTALINE::  // nombre del word: fecha y hora exacta de la copia
::HTALINE::  var fname = pad(f.getFullYear(),4) + '-' + pad(f.getMonth()+1,2) + '-' + pad(f.getDate(),2) +
::HTALINE::              '_' + pad(f.getHours(),2) + '-' + pad(f.getMinutes(),2) + '-' + pad(f.getSeconds(),2) + '.doc';
::HTALINE::  // carpeta por equipo: Modelo (S/N). Si ya existe (mismo equipo) se reutiliza.
::HTALINE::  var modelo = String(REP.meta.fab || '').replace(/^\s+|\s+$/g, '');
::HTALINE::  if (!modelo || modelo === ' ') modelo = String(REP.meta.equipo || 'Equipo');
::HTALINE::  var carpeta = sanitizeName(modelo);
::HTALINE::  var sn = String(REP.meta.snEquipo || '').replace(/^\s+|\s+$/g, '');
::HTALINE::  if (sn) carpeta += ' (' + sanitizeName(sn) + ')';
::HTALINE::  var base = baseDir() + '\\Informes';
::HTALINE::  var dir = base + '\\' + carpeta;
::HTALINE::  try {
::HTALINE::    if (!fso().FolderExists(base)) fso().CreateFolder(base);
::HTALINE::    if (!fso().FolderExists(dir)) fso().CreateFolder(dir);
::HTALINE::  } catch (eCarpeta) { logErr('Crear carpeta de informes', (eCarpeta && eCarpeta.message) ? eCarpeta.message : String(eCarpeta)); }
::HTALINE::  var path = dir + '\\' + fname;
::HTALINE::  try {
::HTALINE::    saveText(path, wordHtml());
::HTALINE::    REP.lastFile = path;
::HTALINE::  } catch (e2) {
::HTALINE::    logErr('Guardar informe Word', (e2 && e2.message) ? e2.message : String(e2));
::HTALINE::    alert('No se pudo guardar el informe: ' + e2.message);
::HTALINE::    return;
::HTALINE::  }
::HTALINE::  var el = document.getElementById('alsoDesktop');
::HTALINE::  if (el && el.checked) {
::HTALINE::    try {
::HTALINE::      var d = new ActiveXObject('WScript.Shell').SpecialFolders('Desktop');
::HTALINE::      saveText(d + '\\' + fname, wordHtml());
::HTALINE::    } catch (e3) { logErr('Copia al Escritorio', (e3 && e3.message) ? e3.message : String(e3)); }
::HTALINE::  }
::HTALINE::  dbgLog('Word guardado: ' + fname);
::HTALINE::  if (!silencioso) alert('Informe generado:\n' + path + (el && el.checked ? '\n(Copia guardada tambien en el Escritorio)' : ''));
::HTALINE::}
::HTALINE::
::HTALINE::// ---------------- inicio ----------------
::HTALINE::
::HTALINE::var __iniciado = false;
::HTALINE::function iniciarTodo() {
::HTALINE::  if (__iniciado) return;
::HTALINE::  __iniciado = true;
::HTALINE::  try {
::HTALINE::    window.resizeTo(1050, 760);
::HTALINE::    window.moveTo(90, 50);
::HTALINE::    loadCfg();
::HTALINE::    dbgLog('inicio: esNavegador=' + esNavegador() + ' auto=' + CFG.auto);
::HTALINE::    viewWelcome();
::HTALINE::    iniciarCuenta();
::HTALINE::  } catch (e) {
::HTALINE::    dbgLog('ERROR EN INICIO: ' + e.message);
::HTALINE::    alert('Error al iniciar la auditoria: ' + e.message);
::HTALINE::  }
::HTALINE::}
::HTALINE::window.onload = iniciarTodo;
::HTALINE::iniciarTodo();
::HTALINE::</script>
::HTALINE::</body>
::HTALINE::</html>
::HTALINE::
::HTALINE::
::HTALINE::