@echo off
echo ========================================
echo    INICIANDO SERVICIOS RETO MICRO
echo ========================================
echo.

REM Obtener el directorio del script
set "SCRIPT_DIR=%~dp0"
set "PROJECT_DIR=%SCRIPT_DIR%.."

REM Verificar que estamos en el directorio correcto
if not exist "%PROJECT_DIR%\deployment\compose.yaml" (
    echo ❌ Error: No se puede encontrar deployment/compose.yaml
    echo    Directorio actual: %CD%
    echo    Directorio del proyecto: %PROJECT_DIR%
    echo    Verificando estructura...
    dir "%PROJECT_DIR%"
    pause
    exit /b 1
)

echo ✅ Archivo compose.yaml encontrado en: %PROJECT_DIR%\deployment\compose.yaml
echo.

REM Detener servicios existentes si están corriendo
echo [1/6] Deteniendo servicios existentes...
docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" down
if %errorlevel% neq 0 (
    echo ⚠️  No hay servicios corriendo o error al detener
)

REM Limpiar imágenes y contenedores (opcional)
echo [2/6] Limpiando recursos Docker...
docker system prune -f

REM Construir e iniciar servicios
echo [3/6] Construyendo e iniciando servicios...
docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" up --build -d
if %errorlevel% neq 0 (
    echo ❌ Error al construir/iniciar servicios
    pause
    exit /b 1
)

REM Esperar a que los servicios estén listos
echo [4/6] Esperando a que los servicios estén listos...
echo    ⏳ Esperando Keycloak (puede tomar 2-3 minutos)...
timeout /t 60 /nobreak >nul

REM Verificar estado de los servicios
echo [5/6] Verificando estado de los servicios...
docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" ps

REM Configurar Keycloak
echo [6/6] Configurando Keycloak...
echo    ⏳ Ejecutando script de configuración...
cd "%SCRIPT_DIR%"
powershell -ExecutionPolicy Bypass -File "configure-keycloak-fixed.ps1"
if %errorlevel% neq 0 (
    echo ⚠️  Error al configurar Keycloak, pero los servicios pueden estar funcionando
)

REM Verificar estado final
echo.
echo ========================================
echo    VERIFICACION FINAL
echo ========================================
docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" ps

echo.
echo ========================================
echo    SERVICIOS INICIADOS EXITOSAMENTE
echo ========================================
echo.
echo 🌐 URLs de acceso:
echo    Frontend:       http://localhost:8083
echo    Backend API:    http://localhost:8082
echo    Keycloak Admin: http://localhost:8081
echo.
echo 🔑 Credenciales de prueba:
echo    Usuario: admin
echo    Contraseña: admin
echo    Realm: reto-micro
echo    Cliente: spring-backend
echo.
echo 📋 Comandos utiles:
echo    Ver logs: docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" logs -f
echo    Ver estado: docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" ps
echo    Detener: docker-compose -f "%PROJECT_DIR%\deployment\compose.yaml" down
echo.
echo ⚠️  IMPORTANTE: Si es la primera vez, espera 2-3 minutos
echo    para que Keycloak se inicialice completamente
echo.
pause
