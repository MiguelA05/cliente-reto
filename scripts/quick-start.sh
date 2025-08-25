#!/bin/bash

echo "========================================"
echo "    INICIO RÁPIDO - RETO MICRO"
echo "========================================"
echo ""

echo "🚀 Este script iniciará todos los servicios automáticamente"
echo "📋 Incluye: Keycloak + Backend + PostgreSQL + Frontend"
echo ""

# Verificar Docker
echo "ℹ️  Verificando Docker..."
if ! command -v docker >/dev/null 2>&1; then
    echo "❌ Docker no está instalado. Por favor, instala Docker."
    echo "💡 Descarga desde: https://www.docker.com/products/docker-desktop"
    exit 1
fi

if ! command -v docker-compose >/dev/null 2>&1; then
    echo "❌ Docker Compose no está instalado."
    exit 1
fi

echo "✅ Docker está disponible"
echo ""

# Verificar archivo compose
compose_file="../deployment/compose.yaml"
if [ ! -f "$compose_file" ]; then
    echo "❌ Archivo compose.yaml no encontrado. Ejecuta desde la carpeta scripts/"
    exit 1
fi

echo "✅ Archivo compose.yaml encontrado"
echo ""

# Iniciar servicios
echo "ℹ️  Iniciando servicios (esto puede tomar varios minutos)..."
echo "⏳ Por favor, ten paciencia..."
echo ""

# Obtener directorio del script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

# Detener servicios existentes
docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" down >/dev/null 2>&1

# Iniciar servicios
if docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" up --build -d; then
    echo "✅ Servicios iniciados correctamente"
    echo ""
    
    # Mostrar estado
    echo "ℹ️  Estado de los servicios:"
    docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" ps
    
    echo ""
    echo "========================================"
    echo "🎉 SERVICIOS INICIADOS EXITOSAMENTE"
    echo "========================================"
    
    echo ""
    echo "🌐 URLs de acceso:"
    echo "   Frontend:       http://localhost:8083"
    echo "   Backend API:    http://localhost"
    echo "   PostgreSQL:     localhost:5432"
    echo "   Keycloak Admin: http://localhost:8081"
    
    echo ""
    echo "⏰ IMPORTANTE:"
    echo "   Keycloak necesita 2-3 minutos para estar completamente listo"
    echo ""
    
    echo "🔧 Próximos pasos:"
    echo "   1. Esperar que Keycloak esté listo (2-3 minutos)"
    echo "   2. Configurar Keycloak: ./configure-keycloak-fixed.ps1"
    echo "   3. Verificar sistema: ./verify-persistence.ps1"
    echo ""
    
    echo "📋 Comandos útiles:"
    echo "   Ver estado:     docker-compose -f $PROJECT_DIR/deployment/compose.yaml ps"
    echo "   Ver logs:       docker-compose -f $PROJECT_DIR/deployment/compose.yaml logs -f"
    echo "   Detener:        docker-compose -f $PROJECT_DIR/deployment/compose.yaml down"
    echo ""
    
    echo "💡 Para gestión avanzada, usa: ./manage-services.sh"
    
else
    echo "❌ Error al iniciar servicios"
    echo ""
    echo "🔍 Para debugging:"
    echo "   Ver logs: docker-compose -f $PROJECT_DIR/deployment/compose.yaml logs"
    echo "   Verificar Docker: docker version"
    echo "   Reiniciar Docker Desktop si es necesario"
fi

echo ""
echo "Presiona Enter para continuar..."
read
