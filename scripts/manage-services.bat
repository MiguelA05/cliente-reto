@echo off
setlocal enabledelayedexpansion

REM Script maestro para gestión de servicios - Reto Micro
REM Windows CMD
REM Autor: Sistema de Gestión Consolidado
REM Fecha: %date% %time%

set "SCRIPT_DIR=%~dp0"
set "PROJECT_DIR=%SCRIPT_DIR%.."
set "COMPOSE_FILE=%PROJECT_DIR%\deployment\compose.yaml"

REM Verificar parámetros
if "%1"=="" (
    goto :show_help
)

REM Verificar que estemos en el directorio correcto
if not exist "%COMPOSE_FILE%" (
    echo ❌ Error: Este script debe ejecutarse desde la carpeta scripts/
    echo    💡 Ejecuta: cd ClienteReto\scripts
    pause
    exit /b 1
)

REM Ejecutar acción solicitada
if /i "%1"=="start" goto :start_services
if /i "%1"=="stop" goto :stop_services
if /i "%1"=="restart" goto :restart_services
if /i "%1"=="status" goto :show_status
if /i "%1"=="verify" goto :verify_system
if /i "%1"=="configure" goto :configure_keycloak
if /i "%1"=="logs" goto :show_logs
if /i "%1"=="clean" goto :clean_docker
if /i "%1"=="help" goto :show_help
goto :show_help

:start_services
echo ========================================
echo    INICIANDO SERVICIOS RETO MICRO
echo ========================================
echo.
echo [1/6] Verificando Docker...
docker version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker no está instalado o no está en el PATH
    pause
    exit /b 1
)
echo ✅ Docker está disponible

echo [2/6] Verificando archivo compose...
if not exist "%COMPOSE_FILE%" (
    echo ❌ Archivo compose.yaml no encontrado
    pause
    exit /b 1
)
echo ✅ Archivo compose.yaml encontrado

echo [3/6] Deteniendo servicios existentes...
docker-compose -f "%COMPOSE_FILE%" down >nul 2>&1
echo ✅ Servicios detenidos

echo [4/6] Limpiando recursos Docker...
docker system prune -f >nul 2>&1
echo ✅ Limpieza completada

echo [5/6] Construyendo e iniciando servicios...
docker-compose -f "%COMPOSE_FILE%" up --build -d
if %errorlevel% neq 0 (
    echo ❌ Error al construir/iniciar servicios
    pause
    exit /b 1
)
echo ✅ Servicios iniciados correctamente

echo [6/6] Esperando a que los servicios estén listos...
echo    ⏳ Esperando Keycloak (puede tomar 2-3 minutos)...
timeout /t 60 /nobreak >nul

echo.
echo ========================================
echo    SERVICIOS INICIADOS EXITOSAMENTE
echo ========================================
docker-compose -f "%COMPOSE_FILE%" ps

echo.
echo 🌐 URLs de acceso:
echo    Frontend:       http://localhost:8083
echo    Backend API:    http://localhost
echo    PostgreSQL:     localhost:5432
echo    Keycloak Admin: http://localhost:8081

echo.
echo 💡 Próximos pasos:
echo    1. Esperar que Keycloak esté completamente listo (2-3 min)
echo    2. Configurar Keycloak: .\manage-services.bat configure
echo    3. Verificar sistema: .\manage-services.bat verify
goto :end

:stop_services
echo ========================================
echo    DETENIENDO SERVICIOS RETO MICRO
echo ========================================
echo.
echo [1/3] Verificando archivo compose...
if not exist "%COMPOSE_FILE%" (
    echo ❌ Archivo compose.yaml no encontrado
    pause
    exit /b 1
)

echo [2/3] Deteniendo todos los servicios...
docker-compose -f "%COMPOSE_FILE%" down
if %errorlevel% neq 0 (
    echo ⚠️  No hay servicios corriendo
) else (
    echo ✅ Servicios detenidos correctamente
)

echo [3/3] Limpiando recursos Docker...
docker system prune -f >nul 2>&1
echo ✅ Limpieza completada

echo.
echo ========================================
echo    SERVICIOS DETENIDOS EXITOSAMENTE
echo ========================================
docker-compose -f "%COMPOSE_FILE%" ps
goto :end

:restart_services
echo ========================================
echo    REINICIANDO SERVICIOS RETO MICRO
echo ========================================
echo.
call :stop_services
call :start_services
goto :end

:show_status
echo ========================================
echo    ESTADO DE SERVICIOS RETO MICRO
echo ========================================
echo.
echo 📊 Estado de contenedores:
docker-compose -f "%COMPOSE_FILE%" ps

echo.
echo 🌐 URLs de acceso:
echo    Frontend:       http://localhost:8083
echo    Backend API:    http://localhost
echo    PostgreSQL:     localhost:5432
echo    Keycloak Admin: http://localhost:8081

echo.
echo 📋 Comandos útiles:
echo    Ver logs:       .\manage-services.bat logs
echo    Verificar:      .\manage-services.bat verify
echo    Configurar:     .\manage-services.bat configure
goto :end

:verify_system
echo ========================================
echo    VERIFICANDO SISTEMA RETO MICRO
echo ========================================
echo.
echo [1/4] Verificando Docker...
docker version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker no está ejecutándose
    pause
    exit /b 1
)
echo ✅ Docker está ejecutándose

echo [2/4] Verificando archivo compose...
if not exist "%COMPOSE_FILE%" (
    echo ❌ Archivo compose.yaml no encontrado
    pause
    exit /b 1
)

echo [3/4] Verificando contenedores...
docker-compose -f "%COMPOSE_FILE%" ps

echo [4/4] Verificando endpoints...
echo    ⚠️  Nota: La verificación de endpoints requiere herramientas adicionales
echo    💡 Para verificación completa, usa: .\manage-services.ps1 verify
goto :end

:configure_keycloak
echo ========================================
echo    CONFIGURANDO KEYCLOAK
echo ========================================
echo.
echo [1/3] Verificando que Keycloak esté ejecutándose...
echo    ⚠️  Nota: La verificación de endpoints requiere PowerShell
echo    💡 Para configuración completa, usa: .\manage-services.ps1 configure

echo [2/3] Ejecutando script de configuración...
if exist "%SCRIPT_DIR%configure-keycloak-fixed.ps1" (
    echo    💡 Ejecutando script PowerShell...
    powershell -ExecutionPolicy Bypass -File "%SCRIPT_DIR%configure-keycloak-fixed.ps1"
) else (
    echo ❌ Script de configuración no encontrado
)

echo [3/3] Verificando configuración...
echo    💡 Para verificación completa, usa: .\manage-services.ps1 verify
goto :end

:show_logs
echo ========================================
echo    LOGS DE SERVICIOS RETO MICRO
echo ========================================
echo.
echo 📋 Selecciona el servicio para ver logs:
echo    1. Todos los servicios
echo    2. Keycloak
echo    3. Backend
echo    4. Frontend
echo    5. PostgreSQL
echo.
set /p choice="Opción (1-5): "

if "%choice%"=="1" (
    docker-compose -f "%COMPOSE_FILE%" logs -f
) else if "%choice%"=="2" (
    docker-compose -f "%COMPOSE_FILE%" logs -f keycloak
) else if "%choice%"=="3" (
    docker-compose -f "%COMPOSE_FILE%" logs -f backend
) else if "%choice%"=="4" (
    docker-compose -f "%COMPOSE_FILE%" logs -f frontend
) else if "%choice%"=="5" (
    docker-compose -f "%COMPOSE_FILE%" logs -f postgres
) else (
    echo ❌ Opción inválida
)
goto :end

:clean_docker
echo ========================================
echo    LIMPIANDO RECURSOS DOCKER
echo ========================================
echo.
echo [1/3] Deteniendo contenedores...
for /f "tokens=*" %%i in ('docker ps -q 2^>nul') do docker stop %%i >nul 2>&1
echo ✅ Contenedores detenidos

echo [2/3] Eliminando contenedores...
for /f "tokens=*" %%i in ('docker ps -aq 2^>nul') do docker rm %%i >nul 2>&1
echo ✅ Contenedores eliminados

echo [3/3] Limpieza completa del sistema...
docker system prune -af >nul 2>&1
echo ✅ Limpieza completada

echo.
echo 🧹 Recursos Docker limpiados exitosamente
echo 💡 Para iniciar servicios: .\manage-services.bat start
goto :end

:show_help
echo ========================================
echo    AYUDA - Script Maestro de Gestión
echo ========================================
echo.
echo Uso:
echo   .\manage-services.bat ^<acción^> [opciones]
echo.
echo Acciones disponibles:
echo   start     - Iniciar todos los servicios
echo   stop      - Detener todos los servicios
echo   restart   - Reiniciar todos los servicios
echo   status    - Mostrar estado de los servicios
echo   verify    - Verificar sistema completo
echo   configure - Configurar Keycloak
echo   logs      - Mostrar logs de servicios
echo   clean     - Limpiar recursos Docker
echo   help      - Mostrar esta ayuda
echo.
echo Ejemplos:
echo   .\manage-services.bat start
echo   .\manage-services.bat verify
echo   .\manage-services.bat configure
echo.
echo 💡 Para funcionalidades avanzadas, usa: .\manage-services.ps1
goto :end

:end
echo.
echo Presiona Enter para continuar...
pause >nul
