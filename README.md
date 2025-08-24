# 🚀 Reto Micro - Sistema de Microservicios con Autenticación JWT

## 📋 Descripción del Proyecto

Sistema completo de microservicios que implementa autenticación JWT usando **Keycloak**, **Spring Boot** y un **frontend moderno** con proxy Nginx. El proyecto demuestra una arquitectura de microservicios completa con trazabilidad end-to-end.

## 🏗️ Arquitectura del Sistema

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│    Frontend     │    │     Backend     │    │     Keycloak    │
│   (Port 8083)   │◄──►│   (Port 8082)   │◄──►│   (Port 8081)   │
│   Nginx Proxy   │    │  Spring Boot    │    │   Auth Server   │
│   + React App   │    │   + JWT Auth    │    │   + User Mgmt   │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

### **Componentes Principales:**

1. **🔐 Keycloak (Puerto 8081)**: Servidor de autenticación y autorización
2. **⚙️ Backend (Puerto 8082)**: API REST con Spring Boot y autenticación JWT
3. **🌐 Frontend (Puerto 8083)**: Interfaz web con proxy Nginx para evitar CORS

## 📁 Estructura del Proyecto

```
ClienteReto/
├── 📁 deployment/           # Configuración de Docker y despliegue
│   ├── compose.yaml         # Orquestación de servicios
│   ├── Dockerfile           # Imagen del frontend
│   └── nginx.conf           # Configuración de Nginx
│
├── 📁 scripts/              # Scripts de gestión y automatización
│   ├── start-services.ps1   # Inicio de servicios (PowerShell)
│   ├── start-services.bat   # Inicio de servicios (Windows CMD)
│   ├── start-services.sh    # Inicio de servicios (Linux/Mac)
│   ├── stop-services.ps1    # Parada de servicios (PowerShell)
│   ├── stop-services.bat    # Parada de servicios (Windows CMD)
│   ├── stop-services.sh     # Parada de servicios (Linux/Mac)
│   ├── configure-keycloak-fixed.ps1  # Configuración automática de Keycloak
│   └── configure-keycloak.ps1        # Script original de configuración
│
├── 📁 docs/                 # Documentación técnica y guías
│   ├── DEBUGGING_REPORT.md  # Reporte de debugging del sistema
│   ├── KEYCLOAK_SETUP.md    # Guía de configuración de Keycloak
│   ├── KEYCLOAK_CORS_SETUP.md # Configuración de CORS
│   └── SCRIPTS_README.md    # Documentación de scripts
│
├── 📁 public/               # Aplicación frontend
│   ├── index.html           # Página principal
│   ├── main.js              # Lógica de la aplicación
│   ├── config.js            # Configuración del frontend
│   ├── styles.css           # Estilos CSS
│   └── config.template.js   # Plantilla de configuración
│
├── 📁 keycloak-init/        # Scripts de inicialización de Keycloak
│   ├── Dockerfile           # Imagen de inicialización
│   └── init-keycloak.sh     # Script de configuración (Linux)
│
├── 📁 docker/               # Configuración adicional de Docker
│   ├── entrypoint.sh        # Script de entrada
│   └── nginx.conf           # Configuración alternativa de Nginx
│
├── 📁 resources/            # Recursos adicionales del proyecto
│
└── 📄 README.md             # Este archivo
```

## 🎯 Justificación de la Arquitectura

### **¿Por qué esta estructura?**

#### **1. Separación de Responsabilidades**
- **`deployment/`**: Todo lo relacionado con Docker y despliegue
- **`scripts/`**: Automatización y gestión de servicios
- **`docs/`**: Documentación técnica separada del código
- **`public/`**: Aplicación frontend pura

#### **2. Proxy Nginx para Evitar CORS**
- **Problema**: Los navegadores bloquean peticiones cross-origin
- **Solución**: Proxy Nginx que enruta `/auth/*` → Keycloak y `/api/*` → Backend
- **Beneficio**: Todas las peticiones parecen venir del mismo dominio

#### **3. Configuración Automatizada de Keycloak**
- **Problema**: Configurar Keycloak manualmente es tedioso y propenso a errores
- **Solución**: Scripts PowerShell que crean realm, cliente, usuario y roles automáticamente
- **Beneficio**: Configuración reproducible y consistente

#### **4. Scripts Multiplataforma**
- **Windows**: Scripts `.bat` y `.ps1` (PowerShell recomendado)
- **Linux/Mac**: Scripts `.sh` con permisos de ejecución
- **Beneficio**: Funciona en cualquier entorno de desarrollo

## 🚀 Inicio Rápido

### **Requisitos Previos**
- ✅ Docker Desktop instalado y ejecutándose
- ✅ Docker Compose disponible
- ✅ PowerShell 5.1+ (Windows) o Bash (Linux/Mac)

### **Opción 1: Script Automático (Recomendado)**

**Windows PowerShell:**
```powershell
cd scripts
.\start-services.ps1
```

**Windows CMD:**
```cmd
cd scripts
start-services.bat
```

**Linux/Mac:**
```bash
cd scripts
chmod +x start-services.sh
./start-services.sh
```

### **Opción 2: Comando Manual**
```bash
cd deployment
docker-compose up --build -d
```

### **Opción 3: Scripts de Parada**
```powershell
# Windows
cd scripts
.\stop-services.ps1

# Linux/Mac
cd scripts
./stop-services.sh
```

## 🔧 Configuración Automática

### **¿Qué se configura automáticamente?**

1. **Realm Keycloak**: `reto-micro`
2. **Cliente**: `spring-backend` (public client)
3. **Usuario**: `admin` / `admin`
4. **Rol**: `user` asignado al usuario
5. **Configuración**: Direct access grants habilitado

### **Script de Configuración**
```powershell
cd scripts
.\configure-keycloak-fixed.ps1
```

## 🌐 URLs de Acceso

| Servicio | URL | Descripción |
|----------|-----|-------------|
| **Frontend** | http://localhost:8083 | Interfaz de usuario principal |
| **Backend API** | http://localhost:8082 | API REST protegida |
| **Keycloak Admin** | http://localhost:8081 | Panel de administración |

## 🔑 Credenciales de Prueba

| Campo | Valor |
|-------|-------|
| **Usuario** | `admin` |
| **Contraseña** | `admin` |
| **Realm** | `reto-micro` |
| **Cliente** | `spring-backend` |

## 📱 Guía de Uso del Frontend

### **Flujo de Trabajo:**

1. **Obtener Token**: Usar credenciales `admin` / `admin`
2. **Probar Autenticación**: Verificar que el token funciona
3. **Enviar Saludo**: Probar endpoint protegido con nombre `admin`
4. **Limpiar Logs**: Reiniciar estado de la aplicación

### **Endpoints Disponibles:**
- **`/health`**: Verificación de estado del backend
- **`/saludo?nombre=admin`**: Endpoint protegido que valida el usuario

## 🛠️ Comandos de Mantenimiento

### **Estado de Servicios**
```bash
# Desde el directorio raíz del proyecto (RECOMENDADO)
docker-compose -f deployment/compose.yaml ps

# O navegar a deployment primero
cd deployment
docker-compose ps
```

### **Logs de Servicios**
```bash
# Todos los servicios
docker-compose -f deployment/compose.yaml logs -f

# Servicio específico
docker-compose -f deployment/compose.yaml logs -f frontend
docker-compose -f deployment/compose.yaml logs -f backend
docker-compose -f deployment/compose.yaml logs -f keycloak
```

### **Gestión de Servicios**
```bash
# Reconstruir y reiniciar
docker-compose -f deployment/compose.yaml up --build -d

# Solo reiniciar
docker-compose -f deployment/compose.yaml restart

# Detener todos
docker-compose -f deployment/compose.yaml down
```

### **⚠️ IMPORTANTE: Rutas Corregidas**

**Después de la reorganización del proyecto, las rutas han sido corregidas:**

- ✅ **Backend**: `../../backend-taller1-micro` (desde deployment/)
- ✅ **Frontend**: `..` (desde deployment/) con Dockerfile en raíz
- ✅ **Scripts**: Funcionan desde cualquier ubicación
- ✅ **Compose**: Ubicado en `deployment/compose.yaml`

## 🔍 Solución de Problemas

### **Problemas Comunes y Soluciones**

#### **1. Error de CORS**
- **Síntoma**: `Access to fetch has been blocked by CORS policy`
- **Causa**: Frontend intentando acceder directamente a Keycloak/Backend
- **Solución**: Verificar que el proxy Nginx esté funcionando

#### **2. Frontend no se inicia**
- **Síntoma**: Contenedor en estado "waiting" o "starting"
- **Causa**: Dependencias de healthcheck muy estrictas
- **Solución**: Revisar configuración de `compose.yaml`

#### **3. Token inválido**
- **Síntoma**: Error 401 al usar el token
- **Causa**: Realm o cliente no configurado correctamente
- **Solución**: Ejecutar script de configuración de Keycloak

#### **4. Archivos no se actualizan**
- **Síntoma**: Cambios en código no se reflejan
- **Causa**: Contenedor no reconstruido
- **Solución**: `docker-compose up --build -d frontend`

## 📚 Documentación Adicional

### **Guías Detalladas:**
- **`docs/DEBUGGING_REPORT.md`**: Reporte completo de debugging
- **`docs/KEYCLOAK_SETUP.md`**: Configuración detallada de Keycloak
- **`docs/SCRIPTS_README.md`**: Documentación completa de scripts
- **`docs/KEYCLOAK_CORS_SETUP.md`**: Configuración de CORS

### **Scripts de Gestión:**
- **`scripts/start-services.*`**: Inicio de servicios
- **`scripts/stop-services.*`**: Parada de servicios
- **`scripts/configure-keycloak-*.ps1`**: Configuración de Keycloak

## 🎯 Casos de Uso

### **Desarrollo Diario**
```powershell
cd scripts
.\start-services.ps1 -SkipCleanup  # Inicio rápido
.\stop-services.ps1                 # Parada al final del día
```

### **Debugging y Testing**
```powershell
cd scripts
.\start-services.ps1                # Inicio completo con limpieza
# ... debugging ...
.\stop-services.ps1                 # Limpieza completa
```

### **Presentación/Demo**
```powershell
cd scripts
.\start-services.ps1                # Inicio limpio y completo
# ... demo ...
# Verificar estado: docker-compose -f ../deployment/compose.yaml ps
```

## 🚨 Notas Importantes

### **Tiempos de Inicialización**
- **Keycloak**: 2-3 minutos para inicialización completa
- **Backend**: 1-2 minutos para compilación y ejecución
- **Frontend**: Inmediato una vez que las dependencias estén listas

### **Configuración**
- **NO modificar** la configuración manualmente en Keycloak
- **Para cambios**: Modificar los scripts en `scripts/`
- **Reinicio**: Después de cambios, ejecutar `docker-compose up --build -d`

### **Seguridad**
- **Credenciales por defecto**: Solo para desarrollo
- **Producción**: Cambiar todas las contraseñas y configuraciones
- **HTTPS**: Habilitar en producción

## 📞 Soporte y Contribución

### **Flujo de Debugging Recomendado**

1. **Verificar estado de servicios**: `docker-compose ps`
2. **Revisar logs del servicio problemático**: `docker-compose logs -f <servicio>`
3. **Verificar conectividad**: Probar endpoints individuales
4. **Reconstruir si es necesario**: `docker-compose up --build -d`
5. **Ejecutar configuración de Keycloak**: `.\configure-keycloak-fixed.ps1`

### **Recursos Adicionales**
- **Logs detallados**: `docker-compose -f deployment/compose.yaml logs -f`
- **Estado de contenedores**: `docker-compose -f deployment/compose.yaml ps`
- **Uso de recursos**: `docker stats`
- **Reporte de debugging**: Ver `docs/DEBUGGING_REPORT.md`

## 🎉 Estado del Sistema

**✅ SISTEMA COMPLETAMENTE OPERATIVO Y LISTO PARA USO**

Una vez completados todos los pasos, tendrás:
- **Trazabilidad completa** desde Keycloak hasta el frontend
- **Autenticación JWT** funcionando correctamente
- **Comunicación entre servicios** establecida
- **Endpoints protegidos** respondiendo correctamente
- **Frontend accesible** y funcional
- **Proxy y routing** funcionando correctamente

El sistema está listo para desarrollo, pruebas y uso en entornos de desarrollo.

---

## 📋 Resumen de la Estructura

```
🎯 PROYECTO ORGANIZADO Y DOCUMENTADO
├── 📁 deployment/     # Configuración Docker y despliegue
├── 📁 scripts/        # Automatización y gestión de servicios
├── 📁 docs/           # Documentación técnica completa
├── 📁 public/         # Aplicación frontend
├── 📁 keycloak-init/  # Inicialización de Keycloak
└── 📄 README.md       # Guía principal del proyecto
```

**¿Por qué esta organización?**
- **Separación clara de responsabilidades**
- **Fácil mantenimiento y debugging**
- **Scripts multiplataforma**
- **Documentación centralizada**
- **Configuración automatizada**
- **Sin problemas de CORS**
- **Arquitectura escalable**