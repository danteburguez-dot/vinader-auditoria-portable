@echo off
REM ============================================================
REM  VINADER COMPUTACION - Instalador de autoejecucion USB
REM  Ejecutar UNA VEZ en cada PC donde se quiera que el
REM  pendrive abra la auditoria automaticamente al conectarlo.
REM  >> Ejecutar como ADMINISTRADOR (clic derecho) <<
REM ============================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
  echo.
  echo   [X] Debe ejecutarse como ADMINISTRADOR.
  echo       Clic derecho sobre este archivo ^> "Ejecutar como administrador"
  echo.
  pause
  exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0Instalar-AutoVinader.ps1"
echo.
pause
