#!/bin/bash

echo "========================================"
echo "    INICIANDO SERVICIOS RETO MICRO"
echo "========================================"
echo ""

# Obtener el directorio del script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

# Verificar que estamos en el directorio correcto
if [ ! -f "$PROJECT_DIR/deployment/compose.yaml" ]; then
    echo "❌ Error: No se puede encontrar deployment/compose.yaml"
    echo "   Directorio actual: $(pwd)"
    echo "   Directorio del proyecto: $PROJECT_DIR"
    echo "   Verificando estructura..."
    ls -la "$PROJECT_DIR"
    exit 1
fi

echo "✅ Archivo compose.yaml encontrado en: $PROJECT_DIR/deployment/compose.yaml"
echo ""

# Detener servicios existentes si están corriendo
echo "[1/6] Deteniendo servicios existentes..."
docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" down
if [ $? -ne 0 ]; then
    echo "⚠️  No hay servicios corriendo o error al detener"
fi

# Limpiar imágenes y contenedores (opcional)
echo "[2/6] Limpiando recursos Docker..."
docker system prune -f

# Construir e iniciar servicios
echo "[3/6] Construyendo e iniciando servicios..."
docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" up --build -d
if [ $? -ne 0 ]; then
    echo "❌ Error al construir/iniciar servicios"
    exit 1
fi

# Esperar a que los servicios estén listos
echo "[4/6] Esperando a que los servicios estén listos..."
echo "   ⏳ Esperando Keycloak (puede tomar 2-3 minutos)..."
sleep 60

# Verificar estado de los servicios
echo "[5/6] Verificando estado de los servicios..."
docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" ps

# Configurar Keycloak
echo "[6/6] Configurando Keycloak..."
echo "   ⏳ Ejecutando script de configuración..."

# Verificar si estamos en Windows (WSL) o Linux/Mac
if command -v powershell.exe &> /dev/null; then
    echo "   Detectado WSL, usando PowerShell..."
    cd "$SCRIPT_DIR"
    powershell.exe -ExecutionPolicy Bypass -File "configure-keycloak-fixed.ps1"
    cd "$PROJECT_DIR"
elif [ -f "$SCRIPT_DIR/configure-keycloak.sh" ]; then
    echo "   Usando script de shell..."
    cd "$SCRIPT_DIR"
    chmod +x configure-keycloak.sh
    ./configure-keycloak.sh
    cd "$PROJECT_DIR"
else
    echo "⚠️  No se encontró script de configuración de Keycloak"
    echo "   Por favor, ejecuta manualmente: ./configure-keycloak-fixed.ps1"
fi

# Verificar estado final
echo ""
echo "========================================"
echo "    VERIFICACION FINAL"
echo "========================================"
docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" ps

echo ""
echo "========================================"
echo "    SERVICIOS INICIADOS EXITOSAMENTE"
echo "========================================"
echo ""
echo "🌐 URLs de acceso:"
echo "   Frontend:       http://localhost:8083"
echo "   Backend API:    http://localhost:8082"
echo "   Keycloak Admin: http://localhost:8081"
echo ""
echo "🔑 Credenciales de prueba:"
echo "   Usuario: admin"
echo "   Contraseña: admin"
echo "   Realm: reto-micro"
echo "   Cliente: spring-backend"
echo ""
echo "📋 Comandos utiles:"
echo "   Ver logs: docker-compose -f $PROJECT_DIR/deployment/compose.yaml logs -f"
echo "   Ver estado: docker-compose -f $PROJECT_DIR/deployment/compose.yaml ps"
echo "   Detener: docker-compose -f $PROJECT_DIR/deployment/compose.yaml down"
echo ""
echo "⚠️  IMPORTANTE: Si es la primera vez, espera 2-3 minutos"
echo "   para que Keycloak se inicialice completamente"
echo ""
echo "Presiona Enter para continuar..."
read
