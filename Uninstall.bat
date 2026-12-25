@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul
title VehicleTax Mod - Uninstaller

echo ====================================================================
echo   VehicleTax Mod - Uninstaller
echo ====================================================================
echo.

set "DEFAULT_VODKA=%LOCALAPPDATA%\VODKA"

:ASK_PATH
echo Enter your VODKA folder path:
if exist "%DEFAULT_VODKA%" (
    echo [Tip] Press ENTER to use default path: %DEFAULT_VODKA%
)
echo.
set "USER_PATH="
set /p "USER_PATH=VODKA path: "

if "%USER_PATH%"=="" (
    if exist "%DEFAULT_VODKA%" (
        set "USER_PATH=%DEFAULT_VODKA%"
    ) else (
        echo [ERROR] No path entered.
        goto ASK_PATH
    )
)

set "USER_PATH=%USER_PATH:"=%"
if "%USER_PATH:~-1%"=="\" set "USER_PATH=%USER_PATH:~0,-1%"

for %%I in ("%USER_PATH%") do set "LAST_DIR=%%~nxI"
if /i "%LAST_DIR%"=="mods" (
    set "MODS_DIR=%USER_PATH%"
) else (
    set "MODS_DIR=%USER_PATH%\mods"
)

if not exist "%MODS_DIR%" (
    echo [ERROR] Folder "%MODS_DIR%" not found.
    goto ASK_PATH
)

echo.
if exist "%MODS_DIR%\VehicleTax.asi" (
    del /f /q "%MODS_DIR%\VehicleTax.asi"
    echo Removed: %MODS_DIR%\VehicleTax.asi
) else (
    echo Not found: %MODS_DIR%\VehicleTax.asi
)

if exist "%MODS_DIR%\VehicleTax\assets" (
    rmdir /s /q "%MODS_DIR%\VehicleTax\assets"
    echo Removed: %MODS_DIR%\VehicleTax\assets
)
if exist "%MODS_DIR%\VehicleTax" (
    rmdir "%MODS_DIR%\VehicleTax" 2>nul
)

if exist "%MODS_DIR%\VehicleTax.ini" (
    set /p "DEL_INI=Also delete VehicleTax.ini? (Y/N, default=Y): "
    if /i not "!DEL_INI!"=="N" (
        del /f /q "%MODS_DIR%\VehicleTax.ini"
        echo Removed: %MODS_DIR%\VehicleTax.ini
    )
)

if exist "%MODS_DIR%\VehicleTax_state.ini" (
    set /p "DEL_STATE=Also delete VehicleTax_state.ini (saved unpaid tax state)? (Y/N, default=Y): "
    if /i not "!DEL_STATE!"=="N" (
        del /f /q "%MODS_DIR%\VehicleTax_state.ini"
        echo Removed: %MODS_DIR%\VehicleTax_state.ini
    )
)

echo.
echo Uninstallation complete.
echo.
pause
endlocal
