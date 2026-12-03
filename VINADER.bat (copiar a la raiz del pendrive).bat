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
echo   VINADER COMPUTACION - Configurador y Lanzador
echo  ============================================
echo.
echo  [1/3] Reparando asociacion .hta ...
assoc .hta=htafile >nul
ftype htafile="C:\Windows\System32\mshta.exe" "%%1" %%* >nul
echo        Listo: el doble clic en .hta abre la app.
echo  [2/3] Configurando autoejecucion al conectar el USB ...
powershell -NoProfile -ExecutionPolicy Bypass -Command "$sc = Get-Content -LiteralPath '%~f0' -Raw; $i = $sc.IndexOf('#PS#'); Invoke-Expression $sc.Substring($i+4)"
echo  [3/3] Abriendo la auditoria ...
start "" mshta.exe "%~dp0Vinader Computacion - Portable\Vinader.hta"
echo.
echo  [LISTO] Puedes cerrar esta ventana.
popd
exit /b
#PS#
$ErrorActionPreference = 'Stop'
try {
  $d = Join-Path $env:ProgramData 'Vinader'
  New-Item -ItemType Directory -Force -Path $d | Out-Null
  $v = Join-Path $d 'AutoLaunch.vbs'
  $appRel = 'Vinader Computacion - Portable\Vinader.hta'
  $vbsCode = @'
Option Explicit
Dim wsh, fso, d, i
Set wsh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
For i = 1 To 15
  For Each d In Array("D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z")
    If fso.FileExists(d & ":\__APP_REL__") Then
      wsh.Run "mshta.exe """ & d & ":\__APP_REL__""", 1, False
      WScript.Quit
    End If
  Next
  WScript.Sleep 1500
Next
'@
  $vbsCode = $vbsCode.Replace('__APP_REL__', $appRel)
  $vbsCode | Set-Content -Path $v -Encoding Ascii
  $sub = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'
  $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler
  $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }
  $action = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $v + '"')
  $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
  $principal = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited
  Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger $trig -Action $action -Settings $settings -Principal $principal -Force | Out-Null
  Write-Host '       [OK] Autoejecucion instalada/actualizada.'
} catch {
  Write-Host ('       [X] Error: ' + $_.Exception.Message)
}
