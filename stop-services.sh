#!/bin/bash

echo "========================================"
echo "    DETENIENDO SERVICIOS RETO MICRO"
echo "========================================"
echo ""

echo "[1/3] Deteniendo todos los servicios..."
docker-compose down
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
docker-compose ps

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
