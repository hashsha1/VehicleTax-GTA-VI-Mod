@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul
title VehicleTax Mod - Installer

echo ====================================================================
echo   VehicleTax Mod (GTA VI / VODKA + ViceHook) - Installer
echo   Author: Integer
echo ====================================================================
echo.

set "SRC_DIR=%~dp0files"
if not exist "%SRC_DIR%\VehicleTax.asi" (
    echo [ERROR] Could not find "%SRC_DIR%\VehicleTax.asi".
    echo Please run Install.bat from the extracted VehicleTax folder.
    echo.
    pause
    exit /b 1
)

set "DEFAULT_VODKA=%LOCALAPPDATA%\VODKA"

:ASK_PATH
echo Enter your VODKA folder path (or drag and drop the folder here):
if exist "%DEFAULT_VODKA%" (
    echo [Tip] Press ENTER to use the detected default path: %DEFAULT_VODKA%
)
echo.
set "USER_PATH="
set /p "USER_PATH=VODKA path: "

if "%USER_PATH%"=="" (
    if exist "%DEFAULT_VODKA%" (
        set "USER_PATH=%DEFAULT_VODKA%"
    ) else (
        echo.
        echo [ERROR] No path entered. Please try again.
        echo.
        goto ASK_PATH
    )
)

set "USER_PATH=%USER_PATH:"=%"
if "%USER_PATH:~-1%"=="\" set "USER_PATH=%USER_PATH:~0,-1%"

if not exist "%USER_PATH%" (
    echo.
    echo [ERROR] The folder "%USER_PATH%" does not exist.
    echo Please check the path and try again.
    echo.
    goto ASK_PATH
)

for %%I in ("%USER_PATH%") do set "LAST_DIR=%%~nxI"
if /i "%LAST_DIR%"=="mods" (
    set "MODS_DIR=%USER_PATH%"
) else (
    set "MODS_DIR=%USER_PATH%\mods"
)

if not exist "%MODS_DIR%" (
    mkdir "%MODS_DIR%" 2>nul
    if errorlevel 1 (
        echo.
        echo [ERROR] Could not create target folder "%MODS_DIR%".
        echo.
        pause
        exit /b 1
    )
)

echo.
echo Target folder: %MODS_DIR%

if not exist "%MODS_DIR%\ViceHook.dll" (
    echo [NOTICE] ViceHook.dll was not found in "%MODS_DIR%".
    echo          VehicleTax requires ViceHook inside VODKA to load.
    set /p "CONT=Install anyway? (Y/N): "
    if /i not "!CONT!"=="Y" (
        echo Installation cancelled.
        echo.
        goto ASK_PATH
    )
)

echo.
echo Copying VehicleTax.asi ...
copy /y "%SRC_DIR%\VehicleTax.asi" "%MODS_DIR%\VehicleTax.asi" >nul
if errorlevel 1 (
    echo [ERROR] Failed to copy VehicleTax.asi (is GTA VI currently running?).
    echo Please close the game or unload plugins first, then retry.
    echo.
    pause
    exit /b 1
)

if not exist "%MODS_DIR%\VehicleTax\assets" (
    mkdir "%MODS_DIR%\VehicleTax\assets" 2>nul
)
echo Copying custom phone assets ...
copy /y "%SRC_DIR%\VehicleTax\assets\app_icon.png" "%MODS_DIR%\VehicleTax\assets\app_icon.png" >nul
copy /y "%SRC_DIR%\VehicleTax\assets\app_banner.png" "%MODS_DIR%\VehicleTax\assets\app_banner.png" >nul

if exist "%MODS_DIR%\VehicleTax.ini" (
    echo.
    echo An existing VehicleTax.ini was found.
    set /p "OVERWRITE_INI=Overwrite existing VehicleTax.ini? (Y/N, default=N): "
    if /i "!OVERWRITE_INI!"=="Y" (
        copy /y "%MODS_DIR%\VehicleTax.ini" "%MODS_DIR%\VehicleTax.ini.bak" >nul
        copy /y "%SRC_DIR%\VehicleTax.ini" "%MODS_DIR%\VehicleTax.ini" >nul
        echo VehicleTax.ini updated (backup saved as VehicleTax.ini.bak).
    ) else (
        echo Keeping existing VehicleTax.ini.
    )
) else (
    copy /y "%SRC_DIR%\VehicleTax.ini" "%MODS_DIR%\VehicleTax.ini" >nul
    echo Copying VehicleTax.ini ...
)

echo.
echo ====================================================================
echo   Installation complete!
echo ====================================================================
echo   Installed files:
echo     %MODS_DIR%\VehicleTax.asi
echo     %MODS_DIR%\VehicleTax.ini
echo     %MODS_DIR%\VehicleTax\assets\app_icon.png
echo     %MODS_DIR%\VehicleTax\assets\app_banner.png
echo.
echo   In-game:
echo     - Open your in-game smartphone and launch the VehicleTax app
echo     - Daily vehicle tax is billed automatically at 08:00 AM (BuckMe)
echo     - Press INSERT to hot-reload after editing VehicleTax.ini
echo ====================================================================
echo.
pause
endlocal
