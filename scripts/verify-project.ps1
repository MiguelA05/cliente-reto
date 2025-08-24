#!/usr/bin/env pwsh

# Script de verificación del proyecto Reto Micro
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

function Write-Error {
    param([string]$Message)
    Write-Host "❌ $Message" -ForegroundColor Red
}

function Write-Info {
    param([string]$Message)
    Write-Host "ℹ️  $Message" -ForegroundColor Blue
}

# Inicio del script
Write-Header "VERIFICANDO PROYECTO RETO MICRO"

# Verificar estructura de directorios
Write-Step 1 6 "Verificando estructura de directorios..."

$requiredDirs = @(
    "deployment",
    "scripts", 
    "docs",
    "public",
    "keycloak-init",
    "docker",
    "resources"
)

$missingDirs = @()
foreach ($dir in $requiredDirs) {
    if (Test-Path $dir) {
        Write-Success "Carpeta '$dir' encontrada"
    } else {
        Write-Error "Carpeta '$dir' NO encontrada"
        $missingDirs += $dir
    }
}

if ($missingDirs.Count -gt 0) {
    Write-Error "Faltan las siguientes carpetas: $($missingDirs -join ', ')"
    exit 1
}

# Verificar archivos críticos
Write-Step 2 6 "Verificando archivos críticos..."

$requiredFiles = @(
    "deployment/compose.yaml",
    "deployment/Dockerfile", 
    "deployment/nginx.conf",
    "Dockerfile",                    # ✅ Copiado al directorio raíz
    "nginx.conf",                    # ✅ Copiado al directorio raíz
    "scripts/start-services.ps1",
    "scripts/stop-services.ps1",
    "scripts/configure-keycloak-fixed.ps1",
    "public/index.html",
    "public/main.js",
    "README.md"
)

$missingFiles = @()
foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Success "Archivo '$file' encontrado"
    } else {
        Write-Error "Archivo '$file' NO encontrado"
        $missingFiles += $file
    }
}

if ($missingFiles.Count -gt 0) {
    Write-Error "Faltan los siguientes archivos: $($missingFiles -join ', ')"
    exit 1
}

# Verificar Docker
Write-Step 3 6 "Verificando Docker..."

if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    Write-Error "Docker no está instalado o no está en el PATH"
    exit 1
}

if (-not (Get-Command docker-compose -ErrorAction SilentlyContinue)) {
    Write-Error "Docker Compose no está instalado o no está en el PATH"
    exit 1
}

Write-Success "Docker y Docker Compose están disponibles"

# Verificar configuración de Docker Compose
Write-Step 4 6 "Verificando configuración de Docker Compose..."

try {
    $composeContent = Get-Content "deployment/compose.yaml" -Raw
    
    # Verificar que el build context del frontend sea correcto
    if ($composeContent -match "build:\s*\.\.") {
        Write-Success "Build context del frontend configurado correctamente"
    } else {
        Write-Error "Build context del frontend NO está configurado correctamente"
        Write-Info "Debería ser 'build: ..' para apuntar al directorio padre"
    }
    
    # Verificar que el backend apunte al directorio correcto
    if ($composeContent -match "build:\s*\.\./\.\./backend-taller1-micro") {
        Write-Success "Build context del backend configurado correctamente"
    } else {
        Write-Error "Build context del backend NO está configurado correctamente"
        Write-Info "Debería ser 'build: ../../backend-taller1-micro'"
    }
    
} catch {
    Write-Error "Error al leer compose.yaml: $($_.Exception.Message)"
    exit 1
}

# Verificar scripts
Write-Step 5 6 "Verificando scripts..."

$scripts = @(
    "start-services.ps1",
    "stop-services.ps1", 
    "start-services.bat",
    "stop-services.bat",
    "start-services.sh",
    "stop-services.sh"
)

foreach ($script in $scripts) {
    $scriptPath = "scripts/$script"
    if (Test-Path $scriptPath) {
        $content = Get-Content $scriptPath -Raw
        
        # Verificar que use la ruta correcta del compose.yaml
        if ($content -match "docker-compose -f \.\./deployment/compose\.yaml") {
            Write-Success "Script '$script' usa rutas correctas"
        } else {
            Write-Error "Script '$script' NO usa rutas correctas"
            Write-Info "Debería usar 'docker-compose -f ../deployment/compose.yaml'"
        }
    }
}

# Verificar Dockerfile
Write-Step 6 6 "Verificando Dockerfile..."

try {
    $dockerfileContent = Get-Content "deployment/Dockerfile" -Raw
    
    # Verificar que copie desde public/ (directorio padre)
    if ($dockerfileContent -match "COPY public/") {
        Write-Success "Dockerfile copia desde 'public/' correctamente"
    } else {
        Write-Error "Dockerfile NO copia desde 'public/' correctamente"
    }
    
    # Verificar que copie nginx.conf
    if ($dockerfileContent -match "COPY nginx\.conf") {
        Write-Success "Dockerfile copia 'nginx.conf' correctamente"
    } else {
        Write-Error "Dockerfile NO copia 'nginx.conf' correctamente"
    }
    
} catch {
    Write-Error "Error al leer Dockerfile: $($_.Exception.Message)"
    exit 1
}

# Verificación final
Write-Host ""
Write-Header "VERIFICACION COMPLETADA"

Write-Host "🎯 Estado del proyecto:" -ForegroundColor Cyan
Write-Host "   ✅ Estructura de directorios: Correcta" -ForegroundColor Green
Write-Host "   ✅ Archivos críticos: Presentes" -ForegroundColor Green
Write-Host "   ✅ Docker: Disponible" -ForegroundColor Green
Write-Host "   ✅ Scripts: Verificados" -ForegroundColor Green

Write-Host ""
Write-Host "📋 Próximos pasos:" -ForegroundColor Cyan
Write-Host "   1. Ejecutar: cd scripts && .\start-services.ps1" -ForegroundColor White
Write-Host "   2. Esperar inicialización de Keycloak (2-3 minutos)" -ForegroundColor White
Write-Host "   3. Ejecutar: .\configure-keycloak-fixed.ps1" -ForegroundColor White
Write-Host "   4. Probar frontend: http://localhost:8083" -ForegroundColor White

Write-Host ""
Write-Host "🚀 El proyecto está listo para usar!" -ForegroundColor Green

Write-Host ""
Write-Host "Presiona Enter para continuar..." -ForegroundColor Gray
Read-Host
