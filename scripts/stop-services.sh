#!/bin/bash

echo "========================================"
echo "    DETENIENDO SERVICIOS RETO MICRO"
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
    read -p "Presiona Enter para continuar..."
    exit 1
fi

echo "✅ Archivo compose.yaml encontrado en: $PROJECT_DIR/deployment/compose.yaml"
echo ""

echo "[1/3] Deteniendo todos los servicios..."
docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" down
if [ $? -ne 0 ]; then
    echo "⚠️  No hay servicios corriendo"
else
    echo "✅ Servicios detenidos correctamente"
fi

echo ""
echo "[2/3] Limpiando recursos Docker..."
docker system prune -f
echo "✅ Limpieza completada"

echo ""
echo "[3/3] Verificando estado final..."
docker-compose -f "$PROJECT_DIR/deployment/compose.yaml" ps

echo ""
echo "========================================"
echo "    SERVICIOS DETENIDOS EXITOSAMENTE"
echo "========================================"
echo ""
echo "📋 Para iniciar nuevamente:"
echo "   ./start-services.sh"
echo "   ./start-services.ps1"
echo ""
echo "Presiona Enter para continuar..."
read
