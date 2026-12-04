$ErrorActionPreference = 'Stop'
$base = 'C:\Users\USUARIO\Documents\Proyecto predeterminado\Vinader Computacion - Portable'
$hta = Get-Content (Join-Path $base 'Vinader.hta') -Raw
$ext = [IO.File]::ReadAllText((Join-Path $base 'setup-extract.ps1')).TrimEnd()
$task = [IO.File]::ReadAllText((Join-Path $base 'setup-task.ps1')).TrimEnd()
$b64A = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($ext)).Replace("`r", '').Replace("`n", '')
$b64B = [Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($task)).Replace("`r", '').Replace("`n", '')
Write-Host ("b64A: $($b64A.Length) chars | b64B: $($b64B.Length) chars")
$nl = "`r`n"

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
  'echo  [2/4] Extrayendo aplicacion ...',
  'set "VINADER_BAT=%~f0"',
  'set "VINADER_DRV=%~d0"',
  'powershell -NoProfile -ExecutionPolicy Bypass -EncodedCommand ^',
  $b64A,
  'echo        Listo.',
  'echo  [3/4] Instalando autoejecucion ...',
  'powershell -NoProfile -ExecutionPolicy Bypass -EncodedCommand ^',
  $b64B,
  'echo        Listo.',
  'echo  [4/4] Abriendo la auditoria ...',
  'start "" mshta.exe "%~d0\Vinader\Vinader.hta"',
  'echo.',
  'echo  [LISTO] Puedes cerrar esta ventana. La app ya esta abierta.',
  'popd',
  'exit /b'
) -join $nl

$htaLines = ($hta -split "`r?`n") | ForEach-Object { '::HTALINE::' + $_ }

$bat = $header + $nl + '#HTA#' + $nl + ($htaLines -join $nl)

$dest = Join-Path $base 'VINADER.bat'
[System.IO.File]::WriteAllText($dest, $bat, [System.Text.Encoding]::ASCII)
Write-Host ("VINADER.bat generado: " + [math]::Round((Get-Item $dest).Length/1KB,1) + " KB")

# ---- verificacion ----
$read = [IO.File]::ReadAllText($dest, [System.Text.Encoding]::ASCII)
$occ = [regex]::Matches($read, '-EncodedCommand ([A-Za-z0-9+/=]+)')
Write-Host ("Comandos codificados: " + $occ.Count)
if ($occ.Count -ge 1) {
    $dA = [Text.Encoding]::Unicode.GetString([Convert]::FromBase64String($occ[0].Groups[1].Value))
    Write-Host ("A extrae: " + $dA.Contains('Vinader.hta'))
}
if ($occ.Count -ge 2) {
    $dB = [Text.Encoding]::Unicode.GetString([Convert]::FromBase64String($occ[1].Groups[1].Value))
    Write-Host ("B instala tarea: " + ($dB.Contains('Register-ScheduledTask') -and $dB.Contains('S-1-5-32-545')))
}
$i = $read.LastIndexOf('#HTA#')
$out = $read.Substring($i + 5) -replace '(?m)^::HTALINE::', ''
$orig = [IO.File]::ReadAllText((Join-Path $base 'Vinader.hta'))
Write-Host ("HTA identico: " + ((($out -replace "`r", '').Trim()) -eq (($orig -replace "`r", '').Trim())))
