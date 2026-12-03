# ============================================================
#  VINADER COMPUTACION - Instalador de autoejecucion USB
#  (lo llama Instalar-Autoejecucion.bat; requiere admin)
#
#  Que hace:
#   1. Crea un lanzador silencioso en C:\ProgramData\Vinader
#   2. Registra una tarea programada de Windows que se dispara
#      cuando el sistema configura un nuevo dispositivo (USB)
#      y busca el pendrive de Vinader durante ~25 segundos.
#      Si lo encuentra, abre Vinader.hta en el escritorio del
#      usuario conectado.
#
#  Nota: si la PC esta COMPLETAMENTE congelada (Windows no
#  responde), nada puede ejecutarse; pero si Windows esta
#  lento/desatendido, la app abre sola y arranca sola a los
#  30 segundos (cuenta atras integrada).
# ============================================================

$ErrorActionPreference = 'Stop'
try {
    # 1) Lanzador silencioso (VBS no muestra ventana de consola)
    $dir = Join-Path $env:ProgramData 'Vinader'
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    $vbs = Join-Path $dir 'AutoLaunch.vbs'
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
    $vbsCode | Set-Content -Path $vbs -Encoding Ascii

    # 2) Tarea programada disparada por eventos de conexion de dispositivos
    $sub = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'
    $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler
    $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{
        Enabled      = $true
        Subscription = $sub
    }

    $action   = New-ScheduledTaskAction -Execute 'wscript.exe' -Argument ('"' + $vbs + '"')
    $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
    $principal = New-ScheduledTaskPrincipal -GroupId 'BUILTIN\Users' -RunLevel Limited

    Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' `
        -Trigger $trig -Action $action -Settings $settings -Principal $principal -Force | Out-Null

    Write-Host ''
    Write-Host '  [OK] INSTALADO CORRECTAMENTE' -ForegroundColor Green
    Write-Host '  Al conectar el pendrive de Vinader, la auditoria se abrira'
    Write-Host '  automaticamente y, a los 30 segundos, arrancara sola.'
    Write-Host ''
} catch {
    Write-Host ''
    Write-Host ('  [X] ERROR: ' + $_.Exception.Message) -ForegroundColor Red
    exit 1
}
