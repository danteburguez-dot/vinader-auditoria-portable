@echo off
REM Restaura la asociacion de archivos .hta de Windows
REM (si doble clic en Vinader.hta abre el navegador en vez de la app)
REM Ejecutar como ADMINISTRADOR
net session >nul 2>&1
if %errorlevel% neq 0 (
  echo.
  echo   [X] Debe ejecutarse como ADMINISTRADOR.
  echo.
  pause
  exit /b 1
)
assoc .hta=htafile
ftype htafile="C:\Windows\System32\mshta.exe" "%1" %*
echo.
echo   [OK] Asociacion .hta restaurada.
echo.
pause
