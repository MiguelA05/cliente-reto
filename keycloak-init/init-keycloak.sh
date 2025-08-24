#!/bin/bash

# Script de inicialización para Keycloak
# Este script configura automáticamente el realm, cliente y usuarios

echo "🚀 Inicializando Keycloak..."

# Esperar a que Keycloak esté listo
echo "⏳ Esperando a que Keycloak esté listo..."
until curl -s http://localhost:8081/ > /dev/null; do
    echo "   Keycloak no está listo aún, esperando..."
    sleep 5
done
echo "✅ Keycloak está listo!"

# Esperar un poco más para asegurar que esté completamente inicializado
echo "⏳ Esperando inicialización completa..."
sleep 10

# Obtener token de administrador
echo "🔑 Obteniendo token de administrador..."
ADMIN_TOKEN=$(curl -s -X POST \
    -H "Content-Type: application/x-www-form-urlencoded" \
    -d "username=admin&password=admin&grant_type=password&client_id=admin-cli" \
    "http://localhost:8081/realms/master/protocol/openid-connect/token" | jq -r '.access_token')

if [ "$ADMIN_TOKEN" = "null" ] || [ -z "$ADMIN_TOKEN" ]; then
    echo "❌ Error obteniendo token de administrador"
    exit 1
fi
echo "✅ Token de administrador obtenido"

# Crear realm personalizado
echo "🏰 Creando realm 'reto-micro'..."
curl -s -X POST \
    -H "Authorization: Bearer $ADMIN_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{
        "realm": "reto-micro",
        "enabled": true,
        "displayName": "Reto Micro",
        "loginWithEmailAllowed": false,
        "duplicateEmailsAllowed": false,
        "resetPasswordAllowed": true,
        "editUsernameAllowed": false,
        "bruteForceDetectionEnabled": true,
        "permanentLockout": false,
        "failureFactor": 5,
        "waitIncrementSeconds": 60,
        "quickLoginCheckMilliSeconds": 1000,
        "minimumQuickLoginWaitSeconds": 60,
        "maxFailureWaitSeconds": 900,
        "maxDeltaTimeSeconds": 43200,
        "failureResetTimeSeconds": 43200
    }' \
    "http://localhost:8081/admin/realms"

echo "✅ Realm 'reto-micro' creado"

# Crear cliente para el backend
echo "🔐 Creando cliente 'spring-backend'..."
curl -s -X POST \
    -H "Authorization: Bearer $ADMIN_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{
        "clientId": "spring-backend",
        "enabled": true,
        "publicClient": true,
        "standardFlowEnabled": false,
        "directAccessGrantsEnabled": true,
        "serviceAccountsEnabled": false,
        "redirectUris": ["http://localhost:8083/*"],
        "webOrigins": ["http://localhost:8083"],
        "attributes": {
            "saml.assertion.signature": "false",
            "saml.force.post.binding": "false",
            "saml.multivalued.roles": "false",
            "saml.encrypt": "false",
            "saml.server.signature": "false",
            "saml.server.signature.keyinfo": "false",
            "saml_force_name_id_format": "false",
            "saml.client.signature": "false",
            "saml.authnstatement": "false",
            "saml.onetimeuse.condition": "false",
            "saml_single_logout_service_url_redirect": "http://localhost:8083/*"
        }
    }' \
    "http://localhost:8081/admin/realms/reto-micro/clients"

echo "✅ Cliente 'spring-backend' creado"

# Crear usuario de prueba
echo "👤 Creando usuario 'admin'..."
curl -s -X POST \
    -H "Authorization: Bearer $ADMIN_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{
        "username": "admin",
        "enabled": true,
        "emailVerified": true,
        "firstName": "Admin",
        "lastName": "User",
        "email": "admin@reto-micro.com",
        "credentials": [{
            "type": "password",
            "value": "admin",
            "temporary": false
        }]
    }' \
    "http://localhost:8081/admin/realms/reto-micro/users"

echo "✅ Usuario 'admin' creado"

# Crear rol de usuario
echo "🎭 Creando rol 'user'..."
curl -s -X POST \
    -H "Authorization: Bearer $ADMIN_TOKEN" \
    -H "Content-Type: application/json" \
    -d '{
        "name": "user",
        "description": "Usuario estándar del sistema"
    }' \
    "http://localhost:8081/admin/realms/reto-micro/roles"

echo "✅ Rol 'user' creado"

# Asignar rol al usuario
echo "🔗 Asignando rol 'user' al usuario 'admin'..."
USER_ID=$(curl -s -X GET \
    -H "Authorization: Bearer $ADMIN_TOKEN" \
    "http://localhost:8081/admin/realms/reto-micro/users?username=admin" | jq -r '.[0].id')

ROLE_ID=$(curl -s -X GET \
    -H "Authorization: Bearer $ADMIN_TOKEN" \
    "http://localhost:8081/admin/realms/reto-micro/roles?search=user" | jq -r '.[0].id')

curl -s -X POST \
    -H "Authorization: Bearer $ADMIN_TOKEN" \
    -H "Content-Type: application/json" \
    -d "[{\"id\":\"$ROLE_ID\",\"name\":\"user\"}]" \
    "http://localhost:8081/admin/realms/reto-micro/users/$USER_ID/role-mappings/realm"

echo "✅ Rol asignado al usuario"

echo "🎉 Configuración de Keycloak completada!"
echo ""
echo "📋 Resumen de la configuración:"
echo "   Realm: reto-micro"
echo "   Cliente: spring-backend"
echo "   Usuario: admin"
echo "   Contraseña: admin"
echo "   Rol: user"
echo ""
echo "🌐 URLs de acceso:"
echo "   Keycloak Admin: http://localhost:8081"
echo "   Frontend: http://localhost:8083"
echo "   Backend: http://localhost:8082"
