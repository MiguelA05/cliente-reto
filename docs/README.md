# 📚 Documentación del Proyecto - ClienteReto

## 📋 Descripción

Esta carpeta contiene toda la documentación técnica del proyecto **ClienteReto**, que es el sistema principal de microservicios que integra Keycloak, Spring Boot con persistencia PostgreSQL, y un frontend moderno.

**🎉 ESTADO ACTUAL: SISTEMA COMPLETAMENTE FUNCIONAL Y VERIFICADO**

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

## 📁 Archivos Disponibles

### **🏗️ Estructura y Organización**
- **`PROJECT_STRUCTURE.md`** - Estructura completa del proyecto y organización de carpetas ✅
- **`PROJECT_ORGANIZATION_SUMMARY.md`** - Resumen de la reorganización realizada ✅

### **🔐 Configuración de Keycloak**
- **`KEYCLOAK_SETUP.md`** - Guía completa de configuración de Keycloak ✅
- **`KEYCLOAK_CORS_SETUP.md`** - Configuración de CORS para Keycloak ✅

### **🐛 Reportes de Debugging**
- **`DEBUGGING_REPORT.md`** - Reporte original de debugging del sistema ✅
- **`DEBUGGING_REPORT_ACTUALIZADO.md`** - Reporte actualizado con pruebas desde cero ✅

## 🚀 Inicio Rápido

### **1. Iniciar Servicios**
```bash
# Windows CMD
cd ClienteReto/scripts
.\quick-start.bat                    # Inicio automático completo
# O usar el script maestro:
.\manage-services.bat start          # Con opciones avanzadas

# Linux/macOS
cd ClienteReto/scripts
./quick-start.sh                     # Inicio automático completo
# O usar el script maestro:
./manage-services.sh start           # Con opciones avanzadas
```

### **2. Configurar Keycloak**
```bash
# Esperar 2-3 minutos para que Keycloak esté listo
# Windows CMD
.\manage-services.bat configure     # Configuración automática

# Linux/macOS
./manage-services.sh configure      # Configuración automática
```

### **3. Verificar Sistema**
```bash
# Windows CMD
.\manage-services.bat verify        # Verificación completa
.\manage-services.bat status        # Estado de servicios

# Linux/macOS
./manage-services.sh verify         # Verificación completa
./manage-services.sh status         # Estado de servicios
```

### **4. Acceder a Servicios**
- **Frontend**: http://localhost:8083 ✅ **FUNCIONANDO**
- **Backend API**: http://localhost ✅ **FUNCIONANDO**
- **PostgreSQL**: localhost:5433 ✅ **FUNCIONANDO**
- **Keycloak Admin**: http://localhost:8081 ✅ **FUNCIONANDO**

## 🔧 Gestión de Servicios

### **Script Maestro (Recomendado)**
```bash
# Windows CMD
.\manage-services.bat <acción>

# Linux/macOS
./manage-services.sh <acción>

Acciones disponibles:
  start     - Iniciar todos los servicios ✅ FUNCIONANDO
  stop      - Detener todos los servicios ✅ FUNCIONANDO
  restart   - Reiniciar todos los servicios ✅ FUNCIONANDO
  status    - Mostrar estado de los servicios ✅ FUNCIONANDO
  verify    - Verificar sistema completo ✅ FUNCIONANDO
  configure - Configurar Keycloak ✅ FUNCIONANDO
  logs      - Mostrar logs de servicios ✅ FUNCIONANDO
  clean     - Limpiar recursos Docker ✅ FUNCIONANDO
```

### **Scripts Especializados**
- **`quick-start.*`** - Inicio rápido para usuarios nuevos ✅ **FUNCIONANDO**
- **`configure-keycloak-fixed.ps1`** - Configuración automática de Keycloak ✅ **FUNCIONANDO**

## 📊 Funcionalidades del Sistema

### **🔐 Autenticación y Autorización**
- **Keycloak**: Servidor de identidad y acceso ✅ **FUNCIONANDO**
- **JWT**: Tokens de autenticación seguros ✅ **FUNCIONANDO**
- **OAuth2**: Flujo de autorización estándar ✅ **FUNCIONANDO**

### **🗄️ Persistencia de Datos**
- **PostgreSQL**: Base de datos relacional robusta ✅ **FUNCIONANDO**
- **Spring Data JPA**: Mapeo objeto-relacional ✅ **FUNCIONANDO**
- **Registro de Accesos**: Trazabilidad completa de usuarios ✅ **FUNCIONANDO**

### **🌐 Frontend y Proxy**
- **Nginx**: Proxy reverso y servidor web ✅ **FUNCIONANDO**
- **React**: Aplicación frontend moderna ✅ **FUNCIONANDO**
- **CORS**: Configuración para comunicación entre dominios ✅ **FUNCIONANDO**

### **🐳 Contenedorización**
- **Docker**: Contenedores para todos los servicios ✅ **FUNCIONANDO**
- **Docker Compose**: Orquestación centralizada ✅ **FUNCIONANDO**
- **Red personalizada**: Comunicación segura entre servicios ✅ **FUNCIONANDO**

## 🔍 Solución de Problemas

### **Problemas Comunes**

#### **1. Keycloak no responde**
```bash
# Verificar que esté ejecutándose
# Windows CMD
.\manage-services.bat status

# Linux/macOS
./manage-services.sh status

# Ver logs específicos
# Windows CMD
.\manage-services.bat logs

# Linux/macOS
./manage-services.sh logs

# Esperar más tiempo (Keycloak tarda 2-3 min en inicializar)
# Windows
timeout /t 120

# Linux/macOS
sleep 120
```

#### **2. Backend no se conecta a PostgreSQL**
```bash
# Verificar estado de contenedores
# Windows CMD
.\manage-services.bat status

# Linux/macOS
./manage-services.sh status

# Ver logs del backend
# Windows CMD
.\manage-services.bat logs

# Linux/macOS
./manage-services.sh logs
```

#### **3. Frontend no carga**
```bash
# Verificar proxy Nginx
# Windows CMD
.\manage-services.bat logs

# Linux/macOS
./manage-services.sh logs

# Verificar que el backend esté respondiendo
# Windows
Invoke-WebRequest -Uri "http://localhost/health"

# Linux/macOS
curl http://localhost/health
```

### **Comandos de Debugging**
```bash
# Estado general del sistema
# Windows CMD
.\manage-services.bat status

# Linux/macOS
./manage-services.sh status

# Verificación completa
# Windows CMD
.\manage-services.bat verify

# Linux/macOS
./manage-services.sh verify

# Logs en tiempo real
# Windows CMD
.\manage-services.bat logs

# Linux/macOS
./manage-services.sh logs

# Limpieza completa si hay problemas
# Windows CMD
.\manage-services.bat clean
.\manage-services.bat start

# Linux/macOS
./manage-services.sh clean
./manage-services.sh start
```

## 📋 Casos de Uso

### **🔄 Desarrollo Diario**
```bash
# Windows CMD
# Inicio rápido
.\manage-services.bat start

# Desarrollo...
.\manage-services.bat logs          # Ver logs en tiempo real

# Parada al final del día
.\manage-services.bat stop

# Linux/macOS
# Inicio rápido
./manage-services.sh start

# Desarrollo...
./manage-services.sh logs           # Ver logs en tiempo real

# Parada al final del día
./manage-services.sh stop
```

### **🐛 Debugging y Testing**
```bash
# Windows CMD
# Inicio completo con limpieza
.\manage-services.bat start

# Verificación del sistema
.\manage-services.bat verify

# Análisis de logs
.\manage-services.bat logs

# Parada y limpieza
.\manage-services.bat stop

# Linux/macOS
# Inicio completo con limpieza
./manage-services.sh start

# Verificación del sistema
./manage-services.sh verify

# Análisis de logs
./manage-services.sh logs

# Parada y limpieza
./manage-services.sh stop
```

### **🎯 Presentación/Demo**
```bash
# Windows CMD
# Inicio limpio y completo
.\manage-services.bat start

# Verificación previa
.\manage-services.bat verify

# Demo...
# Mostrar estado final
.\manage-services.bat status

# Linux/macOS
# Inicio limpio y completo
./manage-services.sh start

# Verificación previa
./manage-services.sh verify

# Demo...
# Mostrar estado final
./manage-services.sh status
```

## 🔗 Enlaces Relacionados

### **Proyectos Relacionados**
- **`backend-taller1-micro`** - Backend Spring Boot con persistencia ✅ **INTEGRADO**
- **`reto-api-rest`** - Proyecto de API REST (simplificado)

### **Carpetas del Proyecto**
- **`../scripts/`** - Scripts de automatización y gestión ✅ **CONSOLIDADOS**
- **`../deployment/`** - Configuración Docker y despliegue ✅ **FUNCIONANDO**
- **`../public/`** - Aplicación frontend ✅ **FUNCIONANDO**
- **`../keycloak-init/`** - Inicialización de Keycloak ✅ **FUNCIONANDO**

### **Documentación Externa**
- **Docker**: https://docs.docker.com/
- **Keycloak**: https://www.keycloak.org/documentation
- **Spring Boot**: https://spring.io/projects/spring-boot
- **PostgreSQL**: https://www.postgresql.org/docs/

## 📝 Notas de Desarrollo

### **Requisitos del Sistema**
- **Docker Desktop**: Debe estar ejecutándose ✅ **VERIFICADO**
- **Windows CMD/Linux Bash**: Para scripts consolidados ✅ **IMPLEMENTADO**
- **Puertos disponibles**: 80, 8081, 8083, 5433 ✅ **VERIFICADO**

### **Configuración de Red**
- **Red Docker**: `microservices-network` (172.20.0.0/16) ✅ **FUNCIONANDO**
- **Comunicación interna**: Servicios se comunican por nombres de contenedor ✅ **FUNCIONANDO**
- **Acceso externo**: A través de puertos mapeados en localhost ✅ **FUNCIONANDO**

### **Variables de Entorno**
- **Base de datos**: Configuradas en `../deployment/compose.yaml` ✅ **FUNCIONANDO**
- **Keycloak**: Configuración automática via scripts ✅ **FUNCIONANDO**
- **Backend**: Perfil `docker` activado automáticamente ✅ **FUNCIONANDO**

## 🎉 **ESTADO ACTUAL: SISTEMA COMPLETAMENTE FUNCIONAL**

### **✅ Servicios Verificados y Funcionando:**

| Servicio | Puerto | Estado | URL |
|----------|--------|---------|-----|
| **Backend** | 80 | ✅ **Saludable** | http://localhost |
| **Frontend** | 8083 | ✅ **Funcionando** | http://localhost:8083 |
| **Keycloak** | 8081 | ✅ **Configurado** | http://localhost:8081 |
| **PostgreSQL** | 5433 | ✅ **Saludable** | localhost:5433 |

### **✅ Funcionalidades Verificadas:**
- **Autenticación JWT**: Funcionando correctamente
- **Persistencia de datos**: Base de datos operativa
- **Proxy reverso**: Nginx funcionando
- **CORS**: Configurado correctamente
- **Endpoints protegidos**: Seguridad implementada
- **Scripts consolidados**: Sistema de gestión simplificado

---

**📚 Para más información sobre scripts específicos, consulta `../scripts/README.md`**
