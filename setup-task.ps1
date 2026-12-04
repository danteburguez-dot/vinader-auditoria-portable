try {
  $q = $env:ProgramData + '\Vinader'
  [IO.Directory]::CreateDirectory($q) | Out-Null
  $v = $q + '\AutoLaunch.vbs'
  $l = $q + '\setup_log.txt'
  $w = @'
Option Explicit
Dim wsh, fso, d, p, i
Set wsh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
For i = 1 To 15
  For Each d In Array("D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","W","X","Y","Z")
    p = d & ":\Vinader\Vinader.hta"
    If fso.FileExists(p) Then
      wsh.Run "mshta.exe """ & p & """", 1, False
      WScript.Quit
    End If
  Next
  WScript.Sleep 1500
Next
'@
  [IO.File]::WriteAllText($v, $w, [Text.Encoding]::ASCII)
  [IO.File]::AppendAllText($l, "vbs ok`r`n", [Text.Encoding]::ASCII)
  $s = '<QueryList><Query Id="0"><Select Path="Microsoft-Windows-Kernel-PnP/Configuration">*[System[(EventID=400) or (EventID=410)]]</Select></Query></QueryList>'
  $c = Get-CimClass MSFT_TaskEventTrigger -Namespace Root/Microsoft/Windows/TaskScheduler
  $g = New-CimInstance -CimClass $c -ClientOnly -Property @{ Enabled = $true; Subscription = $s }
  $a = New-ScheduledTaskAction -Execute wscript.exe -Argument ('"' + $v + '"')
  $t = New-ScheduledTaskSettingsSet -DontStopIfGoingOnBatteries -StartWhenAvailable -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
  $r = New-ScheduledTaskPrincipal -GroupId S-1-5-32-545 -RunLevel Limited
  Register-ScheduledTask 'Vinader AutoAuditoria USB' -Trigger $g -Action $a -Settings $t -Principal $r -Force | Out-Null
  [IO.File]::AppendAllText($l, "tarea ok`r`n", [Text.Encoding]::ASCII)
  Write-Host '       [OK] Autoejecucion instalada.'
} catch {
  try { [IO.File]::AppendAllText($l, 'ERROR: ' + $_.Exception.Message + "`r`n", [Text.Encoding]::ASCII) } catch {}
  Write-Host ('       [X] ' + $_.Exception.Message)
}
