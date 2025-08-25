#!/bin/bash

# Script maestro para gestión de servicios - Reto Micro
# Bash (Linux/macOS/WSL)
# Autor: Sistema de Gestión Consolidado
# Fecha: $(date '+%Y-%m-%d %H:%M:%S')

# Obtener el directorio del script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"
COMPOSE_FILE="$PROJECT_DIR/deployment/compose.yaml"

# Funciones de utilidad
write_header() {
    local message="$1"
    echo "========================================"
    echo "    $message"
    echo "========================================"
    echo ""
}

write_step() {
    local step="$1"
    local total="$2"
    local message="$3"
    echo "[$step/$total] $message"
}

write_success() {
    local message="$1"
    echo "✅ $message"
}

write_warning() {
    local message="$1"
    echo "⚠️  $message"
}

write_error() {
    local message="$1"
    echo "❌ $message"
}

write_info() {
    local message="$1"
    echo "ℹ️  $message"
}

show_help() {
    write_header "AYUDA - Script Maestro de Gestión"
    echo "Uso:"
    echo "  ./manage-services.sh <acción> [opciones]"
    echo ""
    echo "Acciones disponibles:"
    echo "  start     - Iniciar todos los servicios"
    echo "  stop      - Detener todos los servicios"
    echo "  restart   - Reiniciar todos los servicios"
    echo "  status    - Mostrar estado de los servicios"
    echo "  verify    - Verificar sistema completo"
    echo "  configure - Configurar Keycloak"
    echo "  logs      - Mostrar logs de servicios"
    echo "  clean     - Limpiar recursos Docker"
    echo "  help      - Mostrar esta ayuda"
    echo ""
    echo "Ejemplos:"
    echo "  ./manage-services.sh start"
    echo "  ./manage-services.sh verify"
    echo "  ./manage-services.sh configure"
    echo ""
    echo "💡 Para funcionalidades avanzadas, usa: ./manage-services.ps1"
}

test_docker_running() {
    if command -v docker >/dev/null 2>&1; then
        docker version >/dev/null 2>&1
        return $?
    fi
    return 1
}

test_compose_file() {
    if [ -f "$COMPOSE_FILE" ]; then
        write_success "Archivo compose.yaml encontrado"
        return 0
    else
        write_error "Archivo compose.yaml no encontrado en: $COMPOSE_FILE"
        return 1
    fi
}

start_services() {
    write_header "INICIANDO SERVICIOS RETO MICRO"
    
    # Verificar Docker
    write_step 1 6 "Verificando Docker..."
    if ! test_docker_running; then
        write_error "Docker no está instalado o no está en el PATH"
        exit 1
    fi
    write_success "Docker está disponible"
    
    # Verificar archivo compose
    write_step 2 6 "Verificando archivo compose..."
    if ! test_compose_file; then
        exit 1
    fi
    
    # Detener servicios existentes
    write_step 3 6 "Deteniendo servicios existentes..."
    docker-compose -f "$COMPOSE_FILE" down >/dev/null 2>&1
    write_success "Servicios detenidos"
    
    # Limpiar recursos Docker
    write_step 4 6 "Limpiando recursos Docker..."
    docker system prune -f >/dev/null 2>&1
    write_success "Limpieza completada"
    
    # Construir e iniciar servicios
    write_step 5 6 "Construyendo e iniciando servicios..."
    if ! docker-compose -f "$COMPOSE_FILE" up --build -d; then
        write_error "Error al construir/iniciar servicios"
        exit 1
    fi
    write_success "Servicios iniciados correctamente"
    
    # Esperar a que los servicios estén listos
    write_step 6 6 "Esperando a que los servicios estén listos..."
    write_info "Esperando Keycloak (puede tomar 2-3 minutos)..."
    sleep 60
    
    # Mostrar estado final
    echo ""
    write_header "SERVICIOS INICIADOS EXITOSAMENTE"
    docker-compose -f "$COMPOSE_FILE" ps
    
    echo ""
    echo "🌐 URLs de acceso:"
    echo "   Frontend:       http://localhost:8083"
    echo "   Backend API:    http://localhost"
    echo "   PostgreSQL:     localhost:5432"
    echo "   Keycloak Admin: http://localhost:8081"
    
    echo ""
    echo "💡 Próximos pasos:"
    echo "   1. Esperar que Keycloak esté completamente listo (2-3 min)"
    echo "   2. Configurar Keycloak: ./manage-services.sh configure"
    echo "   3. Verificar sistema: ./manage-services.sh verify"
}

stop_services() {
    write_header "DETENIENDO SERVICIOS RETO MICRO"
    
    # Verificar archivo compose
    write_step 1 3 "Verificando archivo compose..."
    if ! test_compose_file; then
        exit 1
    fi
    
    # Detener servicios
    write_step 2 3 "Deteniendo todos los servicios..."
    if docker-compose -f "$COMPOSE_FILE" down; then
        write_success "Servicios detenidos correctamente"
    else
        write_warning "No hay servicios corriendo"
    fi
    
    # Limpiar recursos Docker
    write_step 3 3 "Limpiando recursos Docker..."
    docker system prune -f >/dev/null 2>&1
    write_success "Limpieza completada"
    
    # Verificar estado final
    docker-compose -f "$COMPOSE_FILE" ps
    
    echo ""
    write_header "SERVICIOS DETENIDOS EXITOSAMENTE"
}

restart_services() {
    write_header "REINICIANDO SERVICIOS RETO MICRO"
    stop_services
    start_services
}

show_status() {
    write_header "ESTADO DE SERVICIOS RETO MICRO"
    
    if ! test_compose_file; then
        exit 1
    fi
    
    echo "📊 Estado de contenedores:"
    docker-compose -f "$COMPOSE_FILE" ps
    
    echo ""
    echo "🌐 URLs de acceso:"
    echo "   Frontend:       http://localhost:8083"
    echo "   Backend API:    http://localhost"
    echo "   PostgreSQL:     localhost:5432"
    echo "   Keycloak Admin: http://localhost:8081"
    
    echo ""
    echo "📋 Comandos útiles:"
    echo "   Ver logs:       ./manage-services.sh logs"
    echo "   Verificar:      ./manage-services.sh verify"
    echo "   Configurar:     ./manage-services.sh configure"
}

verify_system() {
    write_header "VERIFICANDO SISTEMA RETO MICRO"
    
    # Verificar Docker
    write_step 1 4 "Verificando Docker..."
    if ! test_docker_running; then
        write_error "Docker no está ejecutándose"
        exit 1
    fi
    write_success "Docker está ejecutándose"
    
    # Verificar archivo compose
    write_step 2 4 "Verificando archivo compose..."
    if ! test_compose_file; then
        exit 1
    fi
    
    # Verificar contenedores
    write_step 3 4 "Verificando contenedores..."
    local containers
    containers=$(docker-compose -f "$COMPOSE_FILE" ps --format "table {{.Name}}\t{{.Status}}\t{{.Ports}}")
    if echo "$containers" | grep -q "Up"; then
        write_success "Contenedores ejecutándose"
        echo "$containers"
    else
        write_warning "No hay contenedores ejecutándose"
    fi
    
    # Verificar endpoints
    write_step 4 4 "Verificando endpoints..."
    echo "    ⚠️  Nota: La verificación de endpoints requiere herramientas adicionales"
    echo "    💡 Para verificación completa, usa: ./manage-services.ps1 verify"
}

configure_keycloak() {
    write_header "CONFIGURANDO KEYCLOAK"
    
    # Verificar que Keycloak esté ejecutándose
    write_step 1 3 "Verificando que Keycloak esté ejecutándose..."
    echo "    ⚠️  Nota: La verificación de endpoints requiere PowerShell"
    echo "    💡 Para configuración completa, usa: ./manage-services.ps1 configure"
    
    # Ejecutar script de configuración
    write_step 2 3 "Ejecutando script de configuración..."
    local config_script="$SCRIPT_DIR/configure-keycloak-fixed.ps1"
    if [ -f "$config_script" ]; then
        echo "    💡 Ejecutando script PowerShell..."
        if command -v powershell.exe >/dev/null 2>&1; then
            powershell.exe -ExecutionPolicy Bypass -File "$config_script"
        else
            write_warning "PowerShell no disponible, ejecuta manualmente: $config_script"
        fi
    else
        write_error "Script de configuración no encontrado: $config_script"
        exit 1
    fi
    
    # Verificar configuración
    write_step 3 3 "Verificando configuración..."
    echo "    💡 Para verificación completa, usa: ./manage-services.ps1 verify"
}

show_logs() {
    write_header "LOGS DE SERVICIOS RETO MICRO"
    
    if ! test_compose_file; then
        exit 1
    fi
    
    echo "📋 Selecciona el servicio para ver logs:"
    echo "   1. Todos los servicios"
    echo "   2. Keycloak"
    echo "   3. Backend"
    echo "   4. Frontend"
    echo "   5. PostgreSQL"
    echo ""
    
    read -p "Opción (1-5): " choice
    
    case $choice in
        1) docker-compose -f "$COMPOSE_FILE" logs -f ;;
        2) docker-compose -f "$COMPOSE_FILE" logs -f keycloak ;;
        3) docker-compose -f "$COMPOSE_FILE" logs -f backend ;;
        4) docker-compose -f "$COMPOSE_FILE" logs -f frontend ;;
        5) docker-compose -f "$COMPOSE_FILE" logs -f postgres ;;
        *) write_error "Opción inválida" ;;
    esac
}

clean_docker() {
    write_header "LIMPIANDO RECURSOS DOCKER"
    
    write_step 1 3 "Deteniendo contenedores..."
    docker stop $(docker ps -q 2>/dev/null) 2>/dev/null || true
    write_success "Contenedores detenidos"
    
    write_step 2 3 "Eliminando contenedores..."
    docker rm $(docker ps -aq 2>/dev/null) 2>/dev/null || true
    write_success "Contenedores eliminados"
    
    write_step 3 3 "Limpieza completa del sistema..."
    docker system prune -af >/dev/null 2>&1
    write_success "Limpieza completada"
    
    echo ""
    echo "🧹 Recursos Docker limpiados exitosamente"
    echo "💡 Para iniciar servicios: ./manage-services.sh start"
}

# Función principal
main() {
    # Verificar que estemos en el directorio correcto
    if [ ! -f "$COMPOSE_FILE" ]; then
        write_error "Este script debe ejecutarse desde la carpeta scripts/"
        echo "💡 Ejecuta: cd ClienteReto/scripts"
        exit 1
    fi
    
    # Ejecutar acción solicitada
    case "${1:-}" in
        start) start_services ;;
        stop) stop_services ;;
        restart) restart_services ;;
        status) show_status ;;
        verify) verify_system ;;
        configure) configure_keycloak ;;
        logs) show_logs ;;
        clean) clean_docker ;;
        help|--help|-h) show_help ;;
        "") show_help ;;
        *) 
            write_error "Acción '$1' no reconocida"
            show_help
            ;;
    esac
}

# Ejecutar script
main "$@"
