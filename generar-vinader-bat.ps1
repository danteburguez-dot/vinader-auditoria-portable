$ErrorActionPreference = 'Stop'
$base = 'C:\Users\USUARIO\Documents\Proyecto predeterminado\Vinader Computacion - Portable'
$hta = Get-Content (Join-Path $base 'Vinader.hta') -Raw

# bloque PS de instalacion (sin here-strings anidados)
$nl = "`r`n"
$vbsLines = @(
  'Option Explicit',
  'Dim wsh, fso, d, i',
  'Set wsh = CreateObject("WScript.Shell")',
  'Set fso = CreateObject("Scripting.FileSystemObject")',
  'For i = 1 To 15',
  '  For Each d In Array("D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z")',
  '    If fso.FileExists(d & ":\__APP_REL__") Then',
  '      wsh.Run "mshta.exe """ & d & ":\__APP_REL__""", 1, False',
  '      WScript.Quit',
  '    End If',
  '  Next',
  '  WScript.Sleep 1500',
  'Next'
)
$vbsJoin = ($vbsLines -join $nl)

$psBlock = (
  "\$ErrorActionPreference = 'Stop'",
  'try {',
  "  \$d = Join-Path \$env:ProgramData 'Vinader'",
  '  New-Item -ItemType Directory -Force -Path $d | Out-Null',
  '  $v = Join-Path $d ''AutoLaunch.vbs''',
  "  \$appRel = 'Vinader\Vinader.hta'",
  '  $vbsCode = @(' + ($vbsLines | ForEach-Object { "'" + ($_ -replace "'", "''") + "'" }) -join ', ' + ') -join $nl',
  '  $vbsCode = $vbsCode.Replace(''__APP_REL__'', $appRel)',
  '  $vbsCode | Set-Content -Path $v -Encoding Ascii',
  "  \$sub = '<QueryList><Query Id=`"0`"><Select Path=`"Microsoft-Windows-Kernel-PnP/Configuration`">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'",
  '  $cls = Get-CimClass -ClassName MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler',
  '  $trig = New-CimInstance -CimClass $cls -ClientOnly -Property @{ Enabled = $true; Subscription = $sub }',
  '  $action = New-ScheduledTaskAction -Execute ''wscript.exe'' -Argument (''"'' + $v + ''"'')',
  '  $settings = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)',
  "  \$principal = New-ScheduledTaskPrincipal -GroupId 'S-1-5-32-545' -RunLevel Limited",
  "  Register-ScheduledTask -TaskName 'Vinader AutoAuditoria USB' -Trigger \$trig -Action \$action -Settings \$settings -Principal \$principal -Force | Out-Null",
  "  Write-Host '       [OK] Autoejecucion instalada/actualizada.'",
  '} catch {',
  "  Write-Host ('       [X] Error: ' + \$_.Exception.Message)",
  '}'
) -join $nl

$header = @(
  '@echo off',
  'title Vinader Computacion - Auditoria',
  'net session >nul 2>&1',
  'if %errorlevel% neq 0 (',
  '  echo Solicitando permiso de administrador ^(acepta la ventana azul^)...',
  "  powershell -NoProfile -Command `"Start-Process -FilePath '%~f0' -Verb RunAs`"",
  '  exit /b',
  ')',
  'pushd "%~dp0"',
  'echo.',
  'echo  ============================================',
  'echo   VINADER COMPUTACION - Auditoria portable',
  'echo  ============================================',
  'echo.',
  'echo  [1/4] Reparando asociacion .hta ...',
  'assoc .hta=htafile >nul',
  'ftype htafile="C:\Windows\System32\mshta.exe" "%%1" %%* >nul',
  'echo        Listo.',
  'echo  [2/4] Extrayendo la aplicacion ...',
  "  powershell -NoProfile -Command `"\$t=[IO.File]::ReadAllText('%~f0',[Text.Encoding]::Default); \$i=\$t.LastIndexOf('#HTA#'); \$o=\$t.Substring(\$i+5) -replace '(?m)^::HTALINE::',''; [IO.Directory]::CreateDirectory('%~d0\Vinader') | Out-Null; [IO.File]::WriteAllText('%~d0\Vinader\Vinader.hta',\$o,[Text.Encoding]::UTF8)`"",
  'echo        Listo.',
  'echo  [3/4] Instalando autoejecucion al conectar el USB ...',
  "powershell -NoProfile -ExecutionPolicy Bypass -Command `"\$sc = Get-Content -LiteralPath '%~f0' -Raw; \$i = \$sc.LastIndexOf('#PS#'); Invoke-Expression \$sc.Substring(\$i+4)`"",
  'echo  [4/4] Abriendo la auditoria ...',
  'start "" mshta.exe "%~d0\Vinader\Vinader.hta"',
  'echo.',
  'echo  [LISTO] Puedes cerrar esta ventana. La app ya esta abierta.',
  'popd',
  'exit /b'
) -join $nl

$psLines = ($psBlock -split "`r?`n") | ForEach-Object { '::PSLINE::' + $_ }
$htaLines = ($hta -split "`r?`n") | ForEach-Object { '::HTALINE::' + $_ }

$bat = $header + $nl + '#PS#' + $nl + ($psLines -join $nl) + $nl + '#HTA#' + $nl + ($htaLines -join $nl)

$dest = Join-Path $base 'VINADER.bat'
[System.IO.File]::WriteAllText($dest, $bat, [System.Text.Encoding]::ASCII)
Write-Host ("VINADER.bat generado: " + [math]::Round((Get-Item $dest).Length/1KB) + " KB")

# verificacion de extraccion
$read = [IO.File]::ReadAllText($dest, [Text.Encoding]::Default)
$i = $read.LastIndexOf('#HTA#')
$out = $read.Substring($i + 5) -replace '(?m)^::HTALINE:: ?', ''
$orig = [IO.File]::ReadAllText((Join-Path $base 'Vinader.hta'), [Text.Encoding]::Default)
Write-Host ("Extraccion HTA identica: " + ($out.TrimEnd() -eq $orig.TrimEnd()))
$i2 = $read.LastIndexOf('#PS#')
$psOut = $read.Substring($i2 + 4) -replace '(?m)^::PSLINE:: ?', ''
$psOk = $psOut.Contains('Register-ScheduledTask')
Write-Host ("PS de tarea presente: " + $psOk)
