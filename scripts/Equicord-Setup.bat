@echo off
setlocal EnableExtensions
title Equicord pour Discord Phoenix - Setup (Alpha)
cd /d "%~dp0"

if not exist "%~dp0equicord-inject.exe" goto :missing_files
if not exist "%~dp0equicord.dll" goto :missing_files

:menu
cls
echo ============================================================
echo   Equicord pour Discord Phoenix - Setup (Alpha / Devbuild)
echo ============================================================
echo.
echo   ATTENTION : Version experimentale (alpha).
echo   Ferme uniquement Discord Phoenix, pas le Discord classique.
echo.
echo   [1] Installer Equicord (permanent)
echo   [2] Tester une fois (sans modifier Discord.exe)
echo   [3] Desinstaller Equicord
echo   [4] Quitter
echo.
set "choice="
set /p "choice=Ton choix (1-4) : "

if "%choice%"=="1" goto :install
if "%choice%"=="2" goto :launch
if "%choice%"=="3" goto :uninstall
if "%choice%"=="4" exit /b 0
goto :menu

:install
echo.
echo Fermeture de Discord Phoenix si ouvert...
call :stop_phoenix
echo.
echo Astuce : si "apply Equicord branding? [Y/n]" s'affiche,
echo appuie sur Entree pour Oui (ou tape n pour Non).
echo.
"%~dp0equicord-inject.exe" --install
if errorlevel 1 (
    echo.
    echo [ERREUR] L'installation a echoue. Verifie que Discord Phoenix est bien installe et ferme.
    pause
    goto :menu
)
echo.
echo [OK] Equicord est installe !
echo Tu peux maintenant ouvrir Discord Phoenix normalement.
echo (Le 1er lancement met ~5-10s pour mettre en cache les adresses.)
echo.
pause
goto :menu

:launch
echo.
echo Fermeture de Discord Phoenix si ouvert...
call :stop_phoenix
echo.
echo Lancement de Discord Phoenix avec Equicord (une fois)...
"%~dp0equicord-inject.exe"
if errorlevel 1 (
    echo.
    echo [ERREUR] Le lancement a echoue.
)
echo.
pause
goto :menu

:uninstall
echo.
echo Fermeture de Discord Phoenix si ouvert...
call :stop_phoenix
echo.
"%~dp0equicord-inject.exe" --uninstall
if errorlevel 1 (
    echo.
    echo [ERREUR] La desinstallation a echoue.
) else (
    echo.
    echo [OK] Equicord a ete desinstalle proprement.
)
echo.
pause
goto :menu

:stop_phoenix
powershell -NoProfile -ExecutionPolicy Bypass -Command "Get-Process -Name 'Discord' -ErrorAction SilentlyContinue | Where-Object { $_.Path -and ($_.Path -like '*\DiscordPhoenix\*' -or $_.Path -like '*\phoenix-*') } | Stop-Process -Force -ErrorAction SilentlyContinue" >nul 2>&1
timeout /t 1 /nobreak >nul
exit /b 0

:missing_files
echo ============================================================
echo   [ERREUR] Fichiers manquants !
echo ============================================================
echo.
echo   Decompresse d'abord TOUT le fichier .zip dans un dossier
echo   avant de lancer Equicord-Setup.bat !
echo   (equicord.dll et equicord-inject.exe doivent etre a cote.)
echo.
pause
exit /b 1
