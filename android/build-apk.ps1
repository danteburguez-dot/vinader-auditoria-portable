# ============================================================
#  VINADER COMPUTACION - Compilador de la app Android
#  Genera VinaderAuditoria.apk sin necesidad de Gradle ni
#  Android Studio: usa aapt2 + javac + d8 + apksigner.
#  Requiere: JDK 17 y Android SDK (platforms;android-34 +
#  build-tools;34.0.0) instalados en %LOCALAPPDATA%\Android\Sdk
# ============================================================

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot

# --- Java ---
$jdk = Get-ChildItem 'C:\Program Files\Microsoft' -Directory -Filter 'jdk*' | Select-Object -First 1
if (-not $jdk) { $jdk = Get-ChildItem 'C:\Program Files\Eclipse Adoptium' -Directory -Filter 'jdk*' -ErrorAction SilentlyContinue | Select-Object -First 1 }
if (-not $jdk) { Write-Host '[X] No hay JDK 17 instalado. Ejecuta: winget install Microsoft.OpenJDK.17'; exit 1 }
$env:JAVA_HOME = $jdk.FullName
$env:PATH = "$env:JAVA_HOME\bin;$env:PATH"

# --- SDK ---
$SDK = "$env:LOCALAPPDATA\Android\Sdk"
$BT = "$SDK\build-tools\34.0.0"
$AJAR = "$SDK\platforms\android-34\android.jar"
if (-not (Test-Path "$BT\aapt2.exe")) { Write-Host '[X] Falta Android SDK build-tools 34. Vea LEEME-ANDROID.txt'; exit 1 }

$B = Join-Path $root 'build'
Remove-Item $B -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path "$B\gen","$B\obj","$B\dex" | Out-Null

# --- icono (se genera una vez) ---
$icon = Join-Path $root 'res\drawable\icon.png'
if (-not (Test-Path $icon)) {
    Add-Type -AssemblyName System.Drawing
    $bmp = New-Object System.Drawing.Bitmap 192,192
    $g = [System.Drawing.Graphics]::FromImage($bmp)
    $g.SmoothingMode = 'AntiAlias'
    $g.Clear([System.Drawing.Color]::FromArgb(255,15,23,42))
    $f = New-Object System.Drawing.Font('Segoe UI',72,[System.Drawing.FontStyle]::Bold)
    $br = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255,125,211,252))
    $tb = $g.MeasureString('VC',$f)
    $g.DrawString('VC',$f,$br,((192-$tb.Width)/2),((192-$tb.Height)/2))
    $g.Dispose()
    New-Item -ItemType Directory -Force -Path (Split-Path $icon) | Out-Null
    $bmp.Save($icon,[System.Drawing.Imaging.ImageFormat]::Png)
    $bmp.Dispose()
    Write-Host 'Icono generado.'
}

# --- 1) recursos ---
& "$BT\aapt2.exe" compile --dir "$root\res" -o "$B\res.zip"
if ($LASTEXITCODE -ne 0) { Write-Host '[X] Error en aapt2 compile'; exit 1 }

# --- 2) enlazar recursos + manifest (genera R.java) ---
& "$BT\aapt2.exe" link -o "$B\base.apk" -I $AJAR --manifest "$root\AndroidManifest.xml" --java "$B\gen" --min-sdk-version 24 --target-sdk-version 34 "$B\res.zip"
if ($LASTEXITCODE -ne 0) { Write-Host '[X] Error en aapt2 link'; exit 1 }

# --- 3) compilar java ---
$sources = @((Get-ChildItem "$B\gen\com\vinader\auditoria\R.java").FullName) + (Get-ChildItem "$root\src\com\vinader\auditoria\*.java" | ForEach-Object { $_.FullName })
javac -encoding UTF-8 -classpath $AJAR -d "$B\obj" $sources
if ($LASTEXITCODE -ne 0) { Write-Host '[X] Error de compilacion Java'; exit 1 }

# --- 4) dexear ---
$classes = Get-ChildItem "$B\obj" -Recurse -Filter '*.class' | ForEach-Object { $_.FullName }
& "$BT\d8.bat" --release --lib $AJAR --min-api 24 --output "$B\dex" $classes
if ($LASTEXITCODE -ne 0) { Write-Host '[X] Error en d8'; exit 1 }

# --- 5) empaquetar ---
Copy-Item "$B\base.apk" "$B\vinader.apk" -Force
Push-Location "$B\dex"
jar uf ..\vinader.apk classes.dex
Pop-Location

# --- 6) alinear ---
& "$BT\zipalign.exe" -f 4 "$B\vinader.apk" "$B\vinader-aligned.apk"
if ($LASTEXITCODE -ne 0) { Write-Host '[X] Error en zipalign'; exit 1 }

# --- 7) firmar ---
$ks = Join-Path $root 'debug.keystore'
if (-not (Test-Path $ks)) {
    keytool -genkeypair -keystore $ks -alias vinader -keyalg RSA -keysize 2048 -validity 10000 `
        -storepass vinader123 -keypass vinader123 -dname 'CN=Vinader Computacion,O=Vinader,C=PE'
}
& "$BT\apksigner.bat" sign --ks $ks --ks-pass pass:vinader123 --key-pass pass:vinader123 --out "$root\VinaderAuditoria.apk" "$B\vinader-aligned.apk"
if ($LASTEXITCODE -ne 0) { Write-Host '[X] Error al firmar'; exit 1 }

Write-Host ''
Write-Host "[OK] APK generado: $root\VinaderAuditoria.apk"
