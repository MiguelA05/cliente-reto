#!/usr/bin/env pwsh

# Script de inicio de servicios para Reto Micro
# PowerShell 5.1+ o PowerShell Core 6.0+

param(
    [switch]$SkipCleanup,
    [switch]$SkipKeycloakConfig,
    [switch]$Verbose
)

# Configuración de colores
$Host.UI.RawUI.ForegroundColor = "White"
$Host.UI.RawUI.BackgroundColor = "Black"

function Write-Header {
    param([string]$Message)
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host "    $Message" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    Write-Host ""
}

function Write-Step {
    param([int]$Step, [int]$Total, [string]$Message)
    Write-Host "[$Step/$Total] $Message" -ForegroundColor Yellow
}

function Write-Success {
    param([string]$Message)
    Write-Host "✅ $Message" -ForegroundColor Green
}

function Write-Warning {
    param([string]$Message)
    Write-Host "⚠️  $Message" -ForegroundColor Yellow
}

function Write-Error {
    param([string]$Message)
    Write-Host "❌ $Message" -ForegroundColor Red
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ️  $Message" -ForegroundColor Blue
}

# Inicio del script
Write-Header "INICIANDO SERVICIOS RETO MICRO"

# Verificar Docker
Write-Step 1 6 "Verificando Docker..."
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Error "Docker no está instalado o no está en el PATH"
    exit 1
}

if (-not (Get-Command docker-compose -ErrorAction SilentlyContinue)) {
    Write-Error "Docker Compose no está instalado o no está en el PATH"
    exit 1
}

Write-Success "Docker y Docker Compose están disponibles"

# Detener servicios existentes
Write-Step 2 6 "Deteniendo servicios existentes..."
try {
    docker-compose -f "../deployment/compose.yaml" down
    Write-Success "Servicios detenidos"
} catch {
    Write-Warning "No hay servicios corriendo o error al detener"
}

# Limpiar recursos Docker (opcional)
if (-not $SkipCleanup) {
    Write-Step 3 6 "Limpiando recursos Docker..."
    docker system prune -f
    Write-Success "Limpieza completada"
} else {
    Write-Step 3 6 "Omitiendo limpieza de Docker..."
    Write-Info "Limpieza omitida por parámetro"
}

# Construir e iniciar servicios
Write-Step 4 6 "Construyendo e iniciando servicios..."
try {
    docker-compose -f "../deployment/compose.yaml" up --build -d
    Write-Success "Servicios iniciados correctamente"
} catch {
    Write-Error "Error al construir/iniciar servicios"
    Write-Host "Logs de error:" -ForegroundColor Red
    docker-compose -f "../deployment/compose.yaml" logs
    exit 1
}

# Esperar a que los servicios estén listos
Write-Step 5 6 "Esperando a que los servicios estén listos..."
Write-Info "Esperando Keycloak (puede tomar 2-3 minutos)..."
Start-Sleep -Seconds 60

# Verificar estado de los servicios
Write-Step 6 6 "Verificando estado de los servicios..."
docker-compose -f "../deployment/compose.yaml" ps

# Configurar Keycloak
if (-not $SkipKeycloakConfig) {
    Write-Host ""
    Write-Header "CONFIGURANDO KEYCLOAK"
    
    if (Test-Path "configure-keycloak-fixed.ps1") {
        Write-Info "Ejecutando script de configuración de Keycloak..."
        try {
            & ".\configure-keycloak-fixed.ps1"
            Write-Success "Keycloak configurado correctamente"
        } catch {
            Write-Warning "Error al configurar Keycloak, pero los servicios pueden estar funcionando"
            Write-Host "Error: $($_.Exception.Message)" -ForegroundColor Yellow
        }
    } else {
        Write-Warning "Script de configuración de Keycloak no encontrado"
        Write-Info "Por favor, ejecuta manualmente: .\configure-keycloak-fixed.ps1"
    }
} else {
    Write-Info "Configuración de Keycloak omitida por parámetro"
}

# Verificación final
Write-Host ""
Write-Header "VERIFICACION FINAL"
docker-compose -f "../deployment/compose.yaml" ps

Write-Host ""
Write-Header "SERVICIOS INICIADOS EXITOSAMENTE"

Write-Host "🌐 URLs de acceso:" -ForegroundColor Cyan
Write-Host "   Frontend:       http://localhost:8083" -ForegroundColor White
Write-Host "   Backend API:    http://localhost:8082" -ForegroundColor White
Write-Host "   Keycloak Admin: http://localhost:8081" -ForegroundColor White

Write-Host ""
Write-Host "🔑 Credenciales de prueba:" -ForegroundColor Cyan
Write-Host "   Usuario: admin" -ForegroundColor White
Write-Host "   Contraseña: admin" -ForegroundColor White
Write-Host "   Realm: reto-micro" -ForegroundColor White
Write-Host "   Cliente: spring-backend" -ForegroundColor White

Write-Host ""
Write-Host "📋 Comandos utiles:" -ForegroundColor Cyan
Write-Host "   Ver logs: docker-compose -f ../deployment/compose.yaml logs -f" -ForegroundColor White
Write-Host "   Ver estado: docker-compose -f ../deployment/compose.yaml ps" -ForegroundColor White
Write-Host "   Detener: docker-compose -f ../deployment/compose.yaml down" -ForegroundColor White

Write-Host ""
Write-Host "⚠️  IMPORTANTE: Si es la primera vez, espera 2-3 minutos" -ForegroundColor Yellow
Write-Host "   para que Keycloak se inicialice completamente" -ForegroundColor Yellow

Write-Host ""
Write-Host "🚀 Para probar el frontend, abre: http://localhost:8083" -ForegroundColor Green

# Mostrar parámetros disponibles
Write-Host ""
Write-Host "📖 Parámetros disponibles:" -ForegroundColor Cyan
Write-Host "   -SkipCleanup: Omitir limpieza de Docker" -ForegroundColor White
Write-Host "   -SkipKeycloakConfig: Omitir configuración de Keycloak" -ForegroundColor White
Write-Host "   -Verbose: Mostrar información detallada" -ForegroundColor White

Write-Host ""
Write-Host "Presiona Enter para continuar..." -ForegroundColor Gray
Read-Host
