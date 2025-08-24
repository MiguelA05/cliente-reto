# Script de configuración de Keycloak para PowerShell
# Este script configura automáticamente el realm, cliente y usuarios

Write-Host "🚀 Configurando Keycloak..." -ForegroundColor Green

# Esperar a que Keycloak esté listo
Write-Host "⏳ Esperando a que Keycloak esté listo..." -ForegroundColor Yellow
Start-Sleep -Seconds 30

# Obtener token de administrador
Write-Host "🔑 Obteniendo token de administrador..." -ForegroundColor Yellow
$body = "username=admin&password=admin&grant_type=password&client_id=admin-cli"
try {
    $response = Invoke-WebRequest -Uri "http://localhost:8081/realms/master/protocol/openid-connect/token" -Method POST -Body $body -ContentType "application/x-www-form-urlencoded" -UseBasicParsing
    $tokenData = $response.Content | ConvertFrom-Json
    $adminToken = $tokenData.access_token
    
    if (-not $adminToken) {
        Write-Host "❌ Error obteniendo token de administrador" -ForegroundColor Red
        exit 1
    }
    Write-Host "✅ Token de administrador obtenido" -ForegroundColor Green
} catch {
    Write-Host "❌ Error obteniendo token: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Crear realm personalizado
Write-Host "🏰 Creando realm 'reto-micro'..." -ForegroundColor Yellow
$realmData = @{
    realm = "reto-micro"
    enabled = $true
    displayName = "Reto Micro"
    loginWithEmailAllowed = $false
    duplicateEmailsAllowed = $false
    resetPasswordAllowed = $true
    editUsernameAllowed = $false
} | ConvertTo-Json

try {
    $response = Invoke-WebRequest -Uri "http://localhost:8081/admin/realms" -Method POST -Body $realmData -ContentType "application/json" -Headers @{"Authorization"="Bearer $adminToken"} -UseBasicParsing
    Write-Host "✅ Realm 'reto-micro' creado (Status: $($response.StatusCode))" -ForegroundColor Green
} catch {
    Write-Host "❌ Error creando realm: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Crear cliente para el backend
Write-Host "🔐 Creando cliente 'spring-backend'..." -ForegroundColor Yellow
$clientData = @{
    clientId = "spring-backend"
    enabled = $true
    publicClient = $true
    standardFlowEnabled = $false
    directAccessGrantsEnabled = $true
    serviceAccountsEnabled = $false
    redirectUris = @("http://localhost:8083/*")
    webOrigins = @("http://localhost:8083")
} | ConvertTo-Json

try {
    $response = Invoke-WebRequest -Uri "http://localhost:8081/admin/realms/reto-micro/clients" -Method POST -Body $clientData -ContentType "application/json" -Headers @{"Authorization"="Bearer $adminToken"} -UseBasicParsing
    Write-Host "✅ Cliente 'spring-backend' creado (Status: $($response.StatusCode))" -ForegroundColor Green
} catch {
    Write-Host "❌ Error creando cliente: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Crear usuario de prueba
Write-Host "👤 Creando usuario 'admin'..." -ForegroundColor Yellow
$userData = @{
    username = "admin"
    enabled = $true
    emailVerified = $true
    firstName = "Admin"
    lastName = "User"
    email = "admin@reto-micro.com"
    credentials = @(
        @{
            type = "password"
            value = "admin"
            temporary = $false
        }
    )
} | ConvertTo-Json

try {
    $response = Invoke-WebRequest -Uri "http://localhost:8081/admin/realms/reto-micro/users" -Method POST -Body $userData -ContentType "application/json" -Headers @{"Authorization"="Bearer $adminToken"} -UseBasicParsing
    Write-Host "✅ Usuario 'admin' creado (Status: $($response.StatusCode))" -ForegroundColor Green
} catch {
    Write-Host "❌ Error creando usuario: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

# Crear rol de usuario
Write-Host "🎭 Creando rol 'user'..." -ForegroundColor Yellow
$roleData = @{
    name = "user"
    description = "Usuario estándar del sistema"
} | ConvertTo-Json

try {
    $response = Invoke-WebRequest -Uri "http://localhost:8081/admin/realms/reto-micro/roles" -Method POST -Body $roleData -ContentType "application/json" -Headers @{"Authorization"="Bearer $adminToken"} -UseBasicParsing
    Write-Host "✅ Rol 'user' creado (Status: $($response.StatusCode))" -ForegroundColor Green
} catch {
    Write-Host "❌ Error creando rol: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}

Write-Host "🎉 Configuración de Keycloak completada!" -ForegroundColor Green
Write-Host ""
Write-Host "📋 Resumen de la configuración:" -ForegroundColor Cyan
Write-Host "   Realm: reto-micro" -ForegroundColor White
Write-Host "   Cliente: spring-backend" -ForegroundColor White
Write-Host "   Usuario: admin" -ForegroundColor White
Write-Host "   Contraseña: admin" -ForegroundColor White
Write-Host "   Rol: user" -ForegroundColor White
Write-Host ""
Write-Host "🌐 URLs de acceso:" -ForegroundColor Cyan
Write-Host "   Keycloak Admin: http://localhost:8081" -ForegroundColor White
Write-Host "   Frontend: http://localhost:8083" -ForegroundColor White
Write-Host "   Backend: http://localhost:8082" -ForegroundColor White
