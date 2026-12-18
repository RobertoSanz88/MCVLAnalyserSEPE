@echo off
REM Crea en el Escritorio un acceso directo a MCVLAnalyser (iniciar.bat), con el
REM icono de la app - para quien trabaja con el repo y Python instalado (no con
REM el .exe empaquetado; para ese caso esta build\crear_acceso_directo.bat).
REM Ejecutar una vez tras clonar el repo, desde esta misma carpeta (raiz del repo).
REM
REM Un .bat no puede crear un .lnk por si solo - se genera un .vbs temporal que
REM si sabe hacerlo via WScript.Shell (funciona en cualquier Windows sin tocar
REM politica de ejecucion, a diferencia de un script de PowerShell). Mismo
REM patron que etl\webui\crear_acceso_directo.bat y build\crear_acceso_directo.bat.
setlocal
cd /d "%~dp0"

if not exist "%~dp0iniciar.bat" (
    echo No se encuentra iniciar.bat junto a este .bat.
    echo Ejecuta crear_acceso_directo.bat desde la raiz del repo MCVLAnalyserSEPE.
    pause
    exit /b 1
)

set VBS=%TEMP%\crear_acceso_mcvlanalyser.vbs

> "%VBS%" echo Set oWS = WScript.CreateObject("WScript.Shell")
>> "%VBS%" echo sLinkFile = oWS.SpecialFolders("Desktop") ^& "\MCVLAnalyserSEPE.lnk"
>> "%VBS%" echo Set oLink = oWS.CreateShortcut(sLinkFile)
>> "%VBS%" echo oLink.TargetPath = "%~dp0iniciar.bat"
>> "%VBS%" echo oLink.WorkingDirectory = "%~dp0"
>> "%VBS%" echo oLink.IconLocation = "%~dp0app\static\icon.ico,0"
>> "%VBS%" echo oLink.Description = "Lanza la app de analisis MCVL (colectivos, trayectorias)"
>> "%VBS%" echo oLink.Save

cscript //nologo "%VBS%"
del "%VBS%"

echo.
echo Acceso directo creado en el escritorio: MCVLAnalyserSEPE
pause
