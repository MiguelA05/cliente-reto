#!/usr/bin/env pwsh

# Script para detener servicios de Reto Micro
# PowerShell 5.1+ o PowerShell Core 6.0+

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

# Inicio del script
Write-Header "DETENIENDO SERVICIOS RETO MICRO"

# Obtener el directorio del script
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectDir = Split-Path -Parent $ScriptDir

# Verificar que estamos en el directorio correcto
if (-not (Test-Path "$ProjectDir\deployment\compose.yaml")) {
    Write-Host "❌ Error: No se puede encontrar deployment/compose.yaml" -ForegroundColor Red
    Write-Host "   Directorio actual: $PWD" -ForegroundColor Red
    Write-Host "   Directorio del proyecto: $ProjectDir" -ForegroundColor Red
    Read-Host "Presiona Enter para continuar..."
    exit 1
}

Write-Host "✅ Archivo compose.yaml encontrado en: $ProjectDir\deployment\compose.yaml" -ForegroundColor Green
Write-Host ""

# Detener servicios
Write-Step 1 3 "Deteniendo todos los servicios..."
try {
    docker-compose -f "$ProjectDir\deployment\compose.yaml" down
    Write-Success "Servicios detenidos correctamente"
} catch {
    Write-Warning "No hay servicios corriendo"
}

# Limpiar recursos Docker
Write-Step 2 3 "Limpiando recursos Docker..."
docker system prune -f
Write-Success "Limpieza completada"

# Verificar estado final
Write-Step 3 3 "Verificando estado final..."
docker-compose -f "$ProjectDir\deployment\compose.yaml" ps

Write-Host ""
Write-Header "SERVICIOS DETENIDOS EXITOSAMENTE"

Write-Host "📋 Para iniciar nuevamente:" -ForegroundColor Cyan
Write-Host "   start-services.bat" -ForegroundColor White
Write-Host "   start-services.ps1" -ForegroundColor White
Write-Host "   ./start-services.sh" -ForegroundColor White

Write-Host ""
Write-Host "Presiona Enter para continuar..." -ForegroundColor Gray
Read-Host
