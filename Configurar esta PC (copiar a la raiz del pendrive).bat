@echo off
net session >nul 2>&1
if %errorlevel% neq 0 (
  echo.
  echo   [X] Debe ejecutarse como ADMINISTRADOR.
  echo.
  pause
  exit /b 1
)
assoc .hta=htafile
ftype htafile="C:\Windows\System32\mshta.exe" "%%1" %%*
echo   [OK] Doble clic en .hta ahora abre la app de Vinader.
echo.
echo   Instalando autoejecucion...
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Vinader Computacion - Portable\Instalar-AutoVinader.ps1"
echo.
echo   [LISTO] Puedes cerrar esta ventana.
echo.
pause
