@echo off
REM ============================================================
REM  VINADER COMPUTACION - Desinstalador de autoejecucion USB
REM  Quita la tarea programada y el lanzador creados por
REM  Instalar-Autoejecucion.bat
REM  >> Ejecutar como ADMINISTRADOR (clic derecho) <<
REM ============================================================

net session >nul 2>&1
if %errorlevel% neq 0 (
  echo.
  echo   [X] Debe ejecutarse como ADMINISTRADOR.
  echo.
  pause
  exit /b 1
)

schtasks /Delete /TN "Vinader AutoAuditoria USB" /F 2>nul
rmdir /s /q "%ProgramData%\Vinader" 2>nul

echo.
echo   [OK] Autoejecucion de Vinader desinstalada.
echo.
pause
