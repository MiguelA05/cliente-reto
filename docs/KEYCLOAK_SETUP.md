# Configuración de Keycloak para Resolver Error 401

## Problema Identificado
El error 401 indica que el token JWT no se está validando correctamente en el backend. Esto se debe a una configuración incorrecta en Keycloak.

## Solución: Configuración Correcta del Cliente

### 1. Crear/Configurar el Cliente en Keycloak

1. **Accede a Keycloak Admin Console**: `http://localhost:8081`
2. **Login**: Usuario `admin`, contraseña `admin`
3. **Selecciona el Realm**: `master`

### 2. Configuración del Cliente

#### Crear Nuevo Cliente:
- **Client ID**: `spring-backend` (NO usar "account")
- **Client Protocol**: `openid-connect`
- **Access Type**: `public`

#### Configuración del Cliente:
```
Client ID: spring-backend
Name: Spring Backend
Enabled: ON
Client Protocol: openid-connect
Access Type: public
Standard Flow Enabled: OFF
Direct Access Grants Enabled: ON
Service Accounts Enabled: OFF
OIDC CIBA Grant Enabled: OFF
OAuth 2.0 Device Authorization Grant Enabled: OFF
OAuth 2.0 Dynamic Client Registration Enabled: OFF
```

#### Valid Redirect URIs:
```
http://localhost:8083/*
http://localhost:8082/*
```

#### Web Origins:
```
http://localhost:8083
http://localhost:8082
```

### 3. Actualizar Configuración del Frontend

Modifica `public/config.js`:
```javascript
window.APP_CONFIG = {
  AUTH_URL: "http://localhost:8081/realms/master/protocol/openid-connect/token",
  API_URL: "http://localhost:8082",
  CLIENT_ID: "spring-backend"  // Cambiar de "account" a "spring-backend"
}
```

### 4. Verificar Usuario

Asegúrate de que el usuario `admin` existe en Keycloak:
- **Username**: `admin`
- **Email Verified**: `ON`
- **Enabled**: `ON`
- **Required User Actions**: (vacío)

### 5. Configuración del Realm

En **Realm Settings** → **Tokens**:
- **Access Token Lifespan**: `5 Minutes` (300 segundos)
- **Client Session Idle**: `30 Minutes` (1800 segundos)
- **Client Session Max**: `10 Hours` (36000 segundos)
- **SSO Session Idle**: `30 Minutes` (1800 segundos)
- **SSO Session Max**: `10 Hours` (36000 segundos)

### 6. Reiniciar Servicios

```bash
# Reiniciar Keycloak
docker-compose restart keycloak

# Reiniciar Backend
docker-compose restart backend

# Reiniciar Frontend (si es necesario)
```

### 7. Probar Flujo

1. **Obtener Token**: Usar botón "Obtener Token"
2. **Probar Autenticación**: Usar botón "Probar Endpoint /test"
3. **Enviar Saludo**: Usar botón "Enviar Saludo"

### 8. Verificar Logs

Revisa los logs del backend para ver si hay errores de validación JWT:
```bash
docker-compose logs backend
```

## Problemas Comunes

### Error: "Invalid token"
- Verificar que el `CLIENT_ID` coincida exactamente
- Verificar que el cliente esté habilitado en Keycloak

### Error: "Token expired"
- Verificar la configuración de `Access Token Lifespan`
- Verificar la hora del sistema

### Error: "Invalid signature"
- Verificar que la URL del realm sea correcta
- Verificar que el certificado JWT esté disponible

## Configuración Alternativa

Si persisten los problemas, puedes usar un cliente de tipo `confidential`:

1. **Access Type**: `confidential`
2. **Service Accounts Enabled**: `ON`
3. **Valid Redirect URIs**: `http://localhost:8083/*`
4. **Web Origins**: `http://localhost:8083`

Y agregar en `application.properties`:
```properties
spring.security.oauth2.resourceserver.jwt.client-id=spring-backend
spring.security.oauth2.resourceserver.jwt.client-secret=tu-secret-aqui
```
