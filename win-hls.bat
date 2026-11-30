
@echo off
setlocal EnableExtensions

title Win HLS

:: Check parameter
if "%~1"=="" (
    echo.
    echo ERROR: No se especifico ningun archivo M3U8.
    echo.
    echo Uso:
    echo win-hls.bat "ruta\al\video.m3u8"
    echo.
    exit /b 1
)

:: Check FFmpeg availability
where ffmpeg >nul 2>&1
if errorlevel 1 (
    echo ERROR: FFmpeg no esta disponible en PATH.
    exit /b 1
)

:: Input and output paths
set "INPUT=%~1"
set "OUTPUT=%~dpn1_reconstruido.mkv"

:: Check input file
if not exist "%INPUT%" (
    echo ERROR: No se encuentra el archivo:
    echo "%INPUT%"
    exit /b 1
)

:: Prevent accidental overwrite
if exist "%OUTPUT%" (
    echo ERROR: El archivo de salida ya existe:
    echo "%OUTPUT%"
    echo.
    echo Renombralo o eliminalo antes de continuar.
    exit /b 1
)

echo.
echo ==========================================
echo              Win HLS
echo ==========================================
echo.
echo Entrada:
echo "%INPUT%"
echo.
echo Salida:
echo "%OUTPUT%"
echo.
echo Iniciando reconstruccion...
echo.

:: Reconstruct video and preserve all audio tracks
ffmpeg -hide_banner -stats ^
-protocol_whitelist "file,http,https,tcp,tls,crypto,data" ^
-i "%INPUT%" ^
-map 0:v:0 ^
-map 0:a? ^
-c copy ^
"%OUTPUT%"

:: Check result
if errorlevel 1 (
    echo.
    echo ERROR: La reconstruccion ha fallado.
    echo Revisa los mensajes anteriores.
    exit /b 1
)

echo.
echo ==========================================
echo       RECONSTRUCCION COMPLETADA
echo ==========================================
echo.
echo Archivo generado:
echo "%OUTPUT%"
echo.

exit /b 0




