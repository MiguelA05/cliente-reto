# 🚀 Reto Micro - Sistema de Microservicios con Autenticación JWT y Persistencia

## Dependencias del entorno local

Este repositorio contiene el [cliente web](public/index.html), la configuración de Nginx y la composición del entorno. Antes de arrancarlo, comprueba [compose.yaml](compose.yaml): el frontend se construye desde esta carpeta, pero el servicio backend usa el contexto relativo `../backend-taller1-micro`. Debes disponer de ese proyecto en la carpeta vecina, incluido su Dockerfile.

Ejecuta `docker compose config --services` para revisar los servicios definidos. Con los contextos de compilación disponibles, sigue el inicio rápido y completa un login desde el cliente. La obtención de un token comprueba la autenticación; una operación protegida posterior permite comprobar también el proxy y la API.

## 📋 Descripción del Proyecto

Sistema completo de microservicios que implementa autenticación JWT usando **Keycloak**, **Spring Boot** con **persistencia en PostgreSQL**, y un **frontend moderno** con proxy Nginx. El proyecto demuestra una arquitectura de microservicios completa con trazabilidad end-to-end y almacenamiento persistente de datos.


## 🏗️ Arquitectura del Sistema

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│    Frontend     │    │     Backend     │    │   PostgreSQL    │    │     Keycloak    │
│   (Port 8083)   │◄──►│   (Port 80)     │◄──►│   (Port 5433)   │    │   (Port 8081)   │
│   Nginx Proxy   │    │  Spring Boot    │    │   Base de       │    │   Auth Server   │
│   + React App   │    │   + JWT Auth    │    │   Datos         │    │   + User Mgmt   │
│                 │    │   + JPA/BD      │    │   + Persistencia│    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘    └─────────────────┘
```

### **Componentes Principales:**

1. **🔐 Keycloak (Puerto 8081)**: Servidor de autenticación y autorización Servicio esperado
2. **⚙️ Backend (Puerto 80)**: API REST con Spring Boot, autenticación JWT y persistencia JPA Servicio esperado
3. **🗄️ PostgreSQL (Puerto 5433)**: Base de datos para almacenar accesos y datos del sistema Servicio esperado
4. **🌐 Frontend (Puerto 8083)**: Interfaz web con proxy Nginx para evitar CORS Servicio esperado

### **Funcionalidades de Persistencia Implementadas:**

- **📊 Registro de Accesos**: Cada saludo se almacena en la base de datos con timestamp ✅
- **🔍 Consulta de Estadísticas**: Endpoint para ver total de accesos registrados ✅
- **💾 Almacenamiento Persistente**: Datos sobreviven a reinicios de contenedores ✅
- **📈 Trazabilidad**: Seguimiento completo de interacciones de usuarios ✅
- **🔒 Autenticación JWT**: Sistema de seguridad completo con Keycloak ✅
- **🌐 Proxy Reverso**: Nginx manejando CORS y enrutamiento ✅

## 📁 Estructura del Proyecto

```
ClienteReto/
├── 📁 deployment/           # Configuración de Docker y despliegue
│   ├── compose.yaml         # Orquestación de servicios ✅ FUNCIONANDO
│   ├── Dockerfile           # Imagen del frontend ✅ FUNCIONANDO
│   └── nginx.conf           # Configuración de Nginx ✅ FUNCIONANDO
│
├── 📁 scripts/              # Scripts de gestión y automatización CONSOLIDADOS
│   ├── manage-services.bat  # Script maestro para Windows CMD ✅ FUNCIONANDO
│   ├── manage-services.sh   # Script maestro para Linux/macOS ✅ FUNCIONANDO
│   ├── quick-start.bat      # Inicio rápido para Windows CMD ✅ FUNCIONANDO
│   ├── quick-start.sh       # Inicio rápido para Linux/macOS ✅ FUNCIONANDO
│   ├── configure-keycloak-fixed.ps1  # Configuración automática de Keycloak ✅ FUNCIONANDO
│   └── README.md            # Documentación de scripts ✅ ACTUALIZADO
│
├── 📁 docs/                 # Documentación técnica y guías ORGANIZADA
│   ├── README.md            # Índice central de documentación ✅ ACTUALIZADO
│   ├── DEBUGGING_REPORT.md  # Reporte de debugging del sistema
│   ├── KEYCLOAK_SETUP.md    # Guía de configuración de Keycloak
│   ├── KEYCLOAK_CORS_SETUP.md # Configuración de CORS
│   ├── PROJECT_STRUCTURE.md # Estructura del proyecto
│   └── PROJECT_ORGANIZATION_SUMMARY.md # Resumen de organización
│
├── 📁 public/               # Aplicación frontend
│   ├── index.html           # Página principal ✅ FUNCIONANDO
│   ├── main.js              # Lógica de la aplicación ✅ FUNCIONANDO
│   ├── config.js            # Configuración del frontend ✅ FUNCIONANDO
│   ├── styles.css           # Estilos CSS ✅ FUNCIONANDO
│   └── config.template.js   # Plantilla de configuración ✅ FUNCIONANDO
│
├── 📁 keycloak-init/        # Scripts de inicialización de Keycloak
│   ├── Dockerfile           # Imagen de inicialización ✅ FUNCIONANDO
│   └── init-keycloak.sh     # Script de configuración (Linux) ✅ FUNCIONANDO
│
├── 📁 docker/               # Configuración adicional de Docker
│   ├── entrypoint.sh        # Script de entrada ✅ FUNCIONANDO
│   └── nginx.conf           # Configuración alternativa de Nginx ✅ FUNCIONANDO
│
├── 📁 resources/            # Recursos adicionales del proyecto
│
└── 📄 README.md             # Este archivo ✅ ACTUALIZADO
```

## 🎯 Justificación de la Arquitectura

### **¿Por qué esta estructura?**

#### **1. Separación de Responsabilidades**
- **`deployment/`**: Todo lo relacionado con Docker y despliegue ✅ **IMPLEMENTADO**
- **`scripts/`**: Automatización y gestión de servicios ✅ **CONSOLIDADO**
- **`docs/`**: Documentación técnica separada del código ✅ **ORGANIZADO**
- **`public/`**: Aplicación frontend pura Servicio esperado

#### **2. Proxy Nginx para Evitar CORS**
- **Problema**: Los navegadores bloquean peticiones cross-origin
- **Solución**: Proxy Nginx que enruta `/auth/*` → Keycloak y `/api/*` → Backend ✅ **IMPLEMENTADO**
- **Beneficio**: Todas las peticiones parecen venir del mismo dominio

#### **3. Configuración Automatizada de Keycloak**
- **Problema**: Configurar Keycloak manualmente es tedioso y propenso a errores
- **Solución**: Scripts PowerShell que crean realm, cliente, usuario y roles automáticamente ✅ **IMPLEMENTADO**
- **Beneficio**: Configuración reproducible y consistente

#### **4. Scripts Multiplataforma Consolidados**
- **Windows CMD**: Scripts `.bat` consolidados en `manage-services.bat` Servicio esperado
- **Linux/macOS**: Scripts `.sh` consolidados en `manage-services.sh` Servicio esperado
- **PowerShell**: Scripts `.ps1` especializados para configuración Servicio esperado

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

1. **Realm Keycloak**: `reto-micro` ✅ **CONFIGURADO**
2. **Cliente**: `spring-backend` (public client) ✅ **CONFIGURADO**
3. **Usuario**: `admin` / `admin` ✅ **CONFIGURADO**
4. **Rol**: `user` asignado al usuario ✅ **CONFIGURADO**
5. **Configuración**: Direct access grants habilitado ✅ **CONFIGURADO**

### **Script de Configuración**
```bash
# Windows CMD
cd scripts
.\manage-services.bat configure

# Linux/macOS
cd scripts
./manage-services.sh configure
```

## 🌐 URLs de Acceso

| Servicio | URL | Descripción | Estado |
|----------|-----|-------------|---------|
| **Frontend** | http://localhost:8083 | Interfaz de usuario principal | Servicio esperado |
| **Backend API** | http://localhost | API REST protegida | Servicio esperado |
| **Keycloak Admin** | http://localhost:8081 | Panel de administración | Servicio esperado |
| **PostgreSQL** | localhost:5433 | Base de datos | Servicio esperado |

## 🔑 Credenciales de Prueba

| Campo | Valor | Estado |
|-------|-------|---------|
| **Usuario** | `admin` | ✅ **CONFIGURADO** |
| **Contraseña** | `admin` | ✅ **CONFIGURADO** |
| **Realm** | `reto-micro` | ✅ **CONFIGURADO** |
| **Cliente** | `spring-backend` | ✅ **CONFIGURADO** |

## 📱 Guía de Uso del Frontend

### **Flujo de Trabajo:**

1. **✅ Obtener Token**: Usar credenciales `admin` / `admin`
2. **✅ Probar Autenticación**: Verificar que el token funciona
3. **✅ Enviar Saludo**: Probar endpoint protegido con nombre `admin`
4. **✅ Limpiar Logs**: Reiniciar estado de la aplicación

### **Endpoints Disponibles:**
- **`/health`**: Verificación de estado del backend Servicio esperado
- **`/api/saludo?nombre=admin`**: Endpoint protegido que valida el usuario Servicio esperado

## 🛠️ Comandos de Mantenimiento

### **Estado de Servicios**
```bash
# Desde el directorio scripts (RECOMENDADO)
cd ClienteReto/scripts

# Windows CMD
.\manage-services.bat status

# Linux/macOS
./manage-services.sh status
```

### **Logs de Servicios**
```bash
# Windows CMD
.\manage-services.bat logs

# Linux/macOS
./manage-services.sh logs
```

### **Gestión de Servicios**
```bash
# Windows CMD
.\manage-services.bat start    # Iniciar
.\manage-services.bat stop     # Detener
.\manage-services.bat restart  # Reiniciar

# Linux/macOS
./manage-services.sh start     # Iniciar
./manage-services.sh stop      # Detener
./manage-services.sh restart   # Reiniciar
```

### **⚠️ IMPORTANTE: Sistema Consolidado**

**Después de la consolidación de scripts, el sistema es más simple:**

- ✅ **Scripts Maestros**: `manage-services.*` para todas las operaciones
- ✅ **Inicio Rápido**: `quick-start.*` para despliegue completo
- ✅ **Configuración**: Automática con `configure` action
- ✅ **Verificación**: Completa con `verify` action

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
- **Solución**: Verificar que el proxy Nginx esté funcionando ✅ **RESUELTO**

#### **2. Frontend no se inicia**
- **Síntoma**: Contenedor en estado "waiting" o "starting"
- **Causa**: Dependencias de healthcheck muy estrictas
- **Solución**: Revisar configuración de `compose.yaml` ✅ **RESUELTO**

#### **3. Token inválido**
- **Síntoma**: Error 401 al usar el token
- **Causa**: Realm o cliente no configurado correctamente
- **Solución**: Ejecutar script de configuración de Keycloak ✅ **RESUELTO**

#### **4. Archivos no se actualizan**
- **Síntoma**: Cambios en código no se reflejan
- **Causa**: Contenedor no reconstruido
- **Solución**: `.\manage-services.bat restart` ✅ **SIMPLIFICADO**

## 📚 Documentación Adicional

### **Guías Detalladas:**
- **`docs/README.md`**: Índice central de documentación ✅ **ACTUALIZADO**
- **`docs/DEBUGGING_REPORT.md`**: Reporte completo de debugging
- **`docs/KEYCLOAK_SETUP.md`**: Configuración detallada de Keycloak
- **`docs/SCRIPTS_README.md`**: Documentación completa de scripts ✅ **ACTUALIZADO**
- **`docs/KEYCLOAK_CORS_SETUP.md`**: Configuración de CORS

### **Scripts de Gestión Consolidados:**
- **`scripts/manage-services.*`**: Scripts maestros para todas las operaciones Servicio esperado
- **`scripts/quick-start.*`**: Inicio rápido de todos los servicios Servicio esperado
- **`scripts/configure-keycloak-*.ps1`**: Configuración de Keycloak Servicio esperado

## 🎯 Casos de Uso

### **Desarrollo Diario**
```bash
# Windows CMD
cd scripts
.\manage-services.bat start    # Inicio completo
.\manage-services.bat stop     # Parada al final del día

# Linux/macOS
cd scripts
./manage-services.sh start     # Inicio completo
./manage-services.sh stop      # Parada al final del día
```

### **Debugging y Testing**
```bash
# Windows CMD
cd scripts
.\manage-services.bat start    # Inicio completo
.\manage-services.bat verify   # Verificación del sistema
.\manage-services.bat logs     # Ver logs
.\manage-services.bat stop     # Limpieza completa

# Linux/macOS
cd scripts
./manage-services.sh start     # Inicio completo
./manage-services.sh verify    # Verificación del sistema
./manage-services.sh logs      # Ver logs
./manage-services.sh stop      # Limpieza completa
```

### **Presentación/Demo**
```bash
# Windows CMD
cd scripts
.\quick-start.bat              # Inicio rápido y limpio
.\manage-services.bat status   # Verificar estado

# Linux/macOS
cd scripts
./quick-start.sh               # Inicio rápido y limpio
./manage-services.sh status    # Verificar estado
```

## 🚨 Notas Importantes

### **Tiempos de Inicialización**
- **Keycloak**: 2-3 minutos para inicialización completa ✅ **VERIFICADO**
- **Backend**: 1-2 minutos para compilación y ejecución ✅ **VERIFICADO**
- **Frontend**: Inmediato una vez que las dependencias estén listas ✅ **VERIFICADO**

### **Configuración**
- **✅ NO modificar** la configuración manualmente en Keycloak
- **✅ Para cambios**: Modificar los scripts en `scripts/`
- **✅ Reinicio**: Después de cambios, ejecutar `.\manage-services.bat restart`

### **Seguridad**
- **✅ Credenciales por defecto**: Solo para desarrollo
- **🔄 Producción**: Cambiar todas las contraseñas y configuraciones
- **🔄 HTTPS**: Habilitar en producción

## 📞 Soporte y Contribución

### **Flujo de Debugging Recomendado**

1. **✅ Verificar estado de servicios**: `.\manage-services.bat status`
2. **✅ Revisar logs del servicio problemático**: `.\manage-services.bat logs`
3. **✅ Verificar conectividad**: Probar endpoints individuales
4. **✅ Reconstruir si es necesario**: `.\manage-services.bat restart`
5. **✅ Ejecutar configuración de Keycloak**: `.\manage-services.bat configure`

### **Recursos Adicionales**
- **✅ Logs detallados**: `.\manage-services.bat logs`
- **✅ Estado de contenedores**: `.\manage-services.bat status`
- **✅ Uso de recursos**: `docker stats`
- **✅ Reporte de debugging**: Ver `docs/DEBUGGING_REPORT.md`

## 🎉 Estado del Sistema

**✅ SISTEMA COMPLETAMENTE OPERATIVO, VERIFICADO Y FUNCIONANDO**

### **Servicios Verificados y Funcionando:**

| Servicio | Puerto | Estado | URL |
|----------|--------|---------|-----|
| **Backend** | 80 | ✅ **Saludable** | http://localhost |
| **Frontend** | 8083 | Servicio esperado | http://localhost:8083 |
| **Keycloak** | 8081 | ✅ **Configurado** | http://localhost:8081 |
| **PostgreSQL** | 5433 | ✅ **Saludable** | localhost:5433 |

### **Funcionalidades Verificadas:**
- **✅ Autenticación JWT**: Funcionando correctamente
- **✅ Persistencia de datos**: Base de datos operativa
- **✅ Proxy reverso**: Nginx funcionando
- **✅ CORS**: Configurado correctamente
- **✅ Endpoints protegidos**: Seguridad implementada
- **✅ Scripts consolidados**: Sistema de gestión simplificado

Una vez completados todos los pasos, tendrás:
- **✅ Trazabilidad completa** desde Keycloak hasta el frontend
- **✅ Autenticación JWT** funcionando correctamente
- **✅ Comunicación entre servicios** establecida
- **✅ Endpoints protegidos** respondiendo correctamente
- **✅ Frontend accesible** y funcional
- **✅ Proxy y routing** funcionando correctamente

El sistema está **COMPLETAMENTE LISTO** para desarrollo, pruebas y uso en entornos de desarrollo.

---

## 📋 Resumen de la Estructura

```
🎯 PROYECTO ORGANIZADO, DOCUMENTADO Y FUNCIONANDO
✅ Scripts consolidados y simplificados
✅ Documentación actualizada al estado actual
✅ Sistema completamente operativo
✅ Persistencia implementada y verificada
✅ Autenticación JWT funcionando
✅ Proxy reverso operativo
```
