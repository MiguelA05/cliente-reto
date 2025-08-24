# Configuración de CORS en Keycloak para Resolver Error de CORS

## Problema
El frontend (localhost:8083) no puede hacer peticiones a Keycloak (localhost:8081) debido a políticas de CORS.

## Solución: Configurar CORS en Keycloak

### 1. Acceder a Keycloak Admin Console
- URL: http://localhost:8081
- Usuario: `admin`
- Contraseña: `admin`

### 2. Configurar CORS para el Realm
1. **Seleccionar Realm**: `master`
2. **Ir a**: `Realm Settings` → `Security Defenses` → `CORS`
3. **Configurar**:
   - **Web Origins**: Agregar `http://localhost:8083`
   - **Allowed Origins**: `http://localhost:8083`
   - **Allowed Methods**: `GET, POST, PUT, DELETE, OPTIONS`
   - **Allowed Headers**: `*`
   - **Exposed Headers**: `*`
   - **Supports Credentials**: `ON`
   - **Max Age**: `3600`

### 3. Configurar CORS para el Cliente
1. **Ir a**: `Clients` → `spring-backend`
2. **Configurar**:
   - **Web Origins**: Agregar `http://localhost:8083`
   - **Valid Redirect URIs**: Agregar `http://localhost:8083/*`
   - **Valid Post Logout Redirect URIs**: Agregar `http://localhost:8083/*`

### 4. Verificar Configuración
- Reiniciar el cliente si es necesario
- Probar la petición desde el frontend

## Solución Alternativa: Proxy en el Frontend

Si la configuración de CORS no funciona, podemos configurar un proxy en el frontend.
