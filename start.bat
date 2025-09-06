@echo off
setlocal

REM ===== Configurações =====
set "SRC_DIR=src"
set "OUT_DIR=out"
set "PLUGIN_NAME=NoDespawn.jar"
set "SPIGOT_API=spigot-api-1.21.6-R0.1-SNAPSHOT.jar"

REM ===== Limpar saída =====
echo Limpando saída antiga...
if exist "%OUT_DIR%" rmdir /s /q "%OUT_DIR%"
mkdir "%OUT_DIR%"

REM ===== Compilar classes =====
echo Compilando classes...
javac -cp "%SPIGOT_API%" -d "%OUT_DIR%" "%SRC_DIR%\com\foxsrv\nodespawn\Main.java"

if errorlevel 1 (
    echo ERRO: Falha ao compilar o plugin.
    pause
    exit /b
)

REM ===== Copiar plugin.yml =====
echo Copiando plugin.yml...
mkdir "%OUT_DIR%\META-INF" >nul 2>&1
copy /y "plugin.yml" "%OUT_DIR%\" >nul

REM ===== Empacotar JAR =====
echo Criando %PLUGIN_NAME%...
if exist "%PLUGIN_NAME%" del "%PLUGIN_NAME%"
jar cf "%PLUGIN_NAME%" -C "%OUT_DIR%" .

echo ================================
echo Plugin compilado com sucesso!
echo Gerado: %PLUGIN_NAME%
echo ================================
pause
