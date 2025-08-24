@echo off
echo ========================================
echo    DETENIENDO SERVICIOS RETO MICRO
echo ========================================
echo.

REM Verificar que estamos en el directorio correcto
if not exist "deployment\compose.yaml" (
    echo ❌ Error: No se puede encontrar deployment/compose.yaml
    echo    Directorio actual: %CD%
    pause
    exit /b 1
)

echo ✅ Archivo compose.yaml encontrado
echo.

echo [1/3] Deteniendo todos los servicios...
docker-compose -f "deployment\compose.yaml" down
if %errorlevel% neq 0 (
    echo ⚠️  No hay servicios corriendo
) else (
    echo ✅ Servicios detenidos correctamente
)

echo.
echo [2/3] Limpiando recursos Docker...
docker system prune -f
echo ✅ Limpieza completada

echo.
echo [3/3] Verificando estado final...
docker-compose -f "deployment\compose.yaml" ps

echo.
echo ========================================
echo    SERVICIOS DETENIDOS EXITOSAMENTE
echo ========================================
echo.
echo 📋 Para iniciar nuevamente:
echo    start-services.bat
echo    scripts\start-services.ps1
echo.
pause
