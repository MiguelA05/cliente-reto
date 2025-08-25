# 🚀 Deployment - Frontend con Nginx Configurable

## 📋 Descripción

Este directorio contiene la configuración de deployment del frontend con Nginx que actúa como proxy reverso para evitar problemas de CORS.

## 🔧 Configuración

### Variables de Entorno para Nginx

El frontend ahora usa variables de entorno para configurar las URLs de los servicios:

- **`KEYCLOAK_URL`**: URL del servicio Keycloak (por defecto: `http://keycloak:8080`)
- **`BACKEND_URL`**: URL del servicio Backend (por defecto: `http://backend:80`)

### Archivos de Configuración

- **`nginx.conf`**: Template de configuración de Nginx con variables de entorno
- **`entrypoint.sh`**: Script que sustituye las variables antes de iniciar Nginx
- **`Dockerfile`**: Construye la imagen con el script de entrada personalizado

## 🏗️ Arquitectura

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│    Frontend     │    │     Backend     │    │     Keycloak    │
│   (Port 8083)   │◄──►│   (Port 80)     │◄──►│   (Port 8081)   │
│   Nginx Proxy   │    │  Spring Boot    │    │   Auth Server   │
│   + Static App  │    │   + JWT Auth    │    │   + User Mgmt   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### **Proxy Nginx**
El frontend actúa como proxy que enruta las peticiones:

Frontend (8083) → Nginx Proxy
├── /auth/* → Keycloak:8080
├── /api/* → Backend:80
└── /* → Archivos estáticos

## 🚀 Uso

### 1. Construir y Levantar Servicios

```bash
cd deployment
docker compose up -d --build
```

### 2. Personalizar URLs (Opcional)

Si necesitas cambiar las URLs de los servicios, puedes:

```bash
# Usar variables de entorno personalizadas
KEYCLOAK_URL=http://otro-keycloak:8080 \
BACKEND_URL=http://otro-backend:80 \
docker compose up -d
```

O modificar el `compose.yaml`:

```yaml
frontend:
  environment:
    KEYCLOAK_URL: http://mi-keycloak:8080
    BACKEND_URL: http://mi-backend:80
```

### 3. Verificar Servicios

```bash
# Verificar estado de los contenedores
docker compose ps

# Verificar logs del frontend
docker compose logs frontend

# Probar endpoints
curl http://localhost:8083/
curl http://localhost:8083/api/health
curl http://localhost:8083/auth/realms/reto-micro
```

## 📊 Puertos y URLs

| Servicio | Puerto Interno | Puerto Externo | URL |
|----------|----------------|----------------|-----|
| **Keycloak** | 8080 | 8081 | http://localhost:8081 |
| **Backend** | 80 | 80 | http://localhost:80 |
| **Frontend** | 80 | 8083 | http://localhost:8083 |

## 🔍 Health Checks

### **Keycloak**:
- **Endpoint**: `http://localhost:8080/health/ready`
- **Intervalo**: 30 segundos
- **Timeout**: 10 segundos

### **Backend**:
- **Endpoint**: `http://localhost:80/health`
- **Estado**: Verificado automáticamente

## 🛠️ Troubleshooting

### Problemas Comunes

1. **Nginx no inicia**: Verificar que las variables de entorno estén definidas
2. **Proxy no funciona**: Verificar que los servicios backend y keycloak estén corriendo
3. **CORS errors**: Verificar que las URLs en las variables de entorno sean correctas

### Logs

```bash
# Ver logs del frontend
docker compose logs frontend

# Ver logs en tiempo real
docker compose logs -f frontend
```

## 📝 Notas

- Las variables de entorno se sustituyen al iniciar el contenedor
- Los valores por defecto están en `entrypoint.sh`
- El proxy Nginx evita problemas de CORS entre servicios
- Los archivos estáticos se sirven desde `/usr/share/nginx/html`
