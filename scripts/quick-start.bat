@echo off
echo ========================================
echo    INICIO RÁPIDO - RETO MICRO
echo ========================================
echo.

echo 🚀 Este script iniciará todos los servicios automáticamente
echo 📋 Incluye: Keycloak + Backend + PostgreSQL + Frontend
echo.

REM Verificar Docker
echo ℹ️  Verificando Docker...
docker version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker no está instalado. Por favor, instala Docker Desktop.
    echo 💡 Descarga desde: https://www.docker.com/products/docker-desktop
    pause
    exit /b 1
)

docker-compose --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Docker Compose no está instalado.
    pause
    exit /b 1
)

echo ✅ Docker está disponible
echo.

REM Verificar archivo compose
set "composeFile=../deployment/compose.yaml"
if not exist "%composeFile%" (
    echo ❌ Archivo compose.yaml no encontrado. Ejecuta desde la carpeta scripts/
    pause
    exit /b 1
)

echo ✅ Archivo compose.yaml encontrado
echo.

REM Iniciar servicios
echo ℹ️  Iniciando servicios (esto puede tomar varios minutos)...
echo ⏳ Por favor, ten paciencia...
echo.

REM Obtener directorio del script
set "SCRIPT_DIR=%~dp0"
set "PROJECT_DIR=%SCRIPT_DIR%.."

try (
    REM Detener servicios existentes
    docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" down >nul 2>&1
    
    REM Iniciar servicios
    docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" up --build -d
    
    echo ✅ Servicios iniciados correctamente
    echo.
    
    REM Mostrar estado
    echo ℹ️  Estado de los servicios:
    docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" ps
    
    echo.
    echo ========================================
    echo 🎉 SERVICIOS INICIADOS EXITOSAMENTE
    echo ========================================
    
    echo.
    echo 🌐 URLs de acceso:
    echo    Frontend:       http://localhost:8083
    echo    Backend API:    http://localhost
    echo    PostgreSQL:     localhost:5432
    echo    Keycloak Admin: http://localhost:8081
    
    echo.
    echo ⏰ IMPORTANTE:
    echo    Keycloak necesita 2-3 minutos para estar completamente listo
    echo.
    
    echo 🔧 Próximos pasos:
    echo    1. Esperar que Keycloak esté listo (2-3 minutos)
    echo    2. Configurar Keycloak: .\configure-keycloak-fixed.ps1
    echo    3. Verificar sistema: .\verify-persistence.ps1
    echo.
    
    echo 📋 Comandos útiles:
    echo    Ver estado:     docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" ps
    echo    Ver logs:       docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" logs -f
    echo    Detener:        docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" down
    echo.
    
    echo 💡 Para gestión avanzada, usa: .\manage-services.bat
    
) catch (
    echo ❌ Error al iniciar servicios
    echo.
    echo 🔍 Para debugging:
    echo    Ver logs: docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" logs
    echo    Verificar Docker: docker version
    echo    Reiniciar Docker Desktop si es necesario
)

echo.
echo Presiona Enter para continuar...
pause >nul
