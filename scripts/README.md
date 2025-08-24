# ⚡ Scripts de Automatización - Reto Micro

## 📋 Descripción

Esta carpeta contiene todos los scripts de automatización para gestionar el proyecto **Reto Micro**. Los scripts están diseñados para funcionar en múltiples plataformas y automatizar tareas comunes.

## 🚀 Scripts de Inicio de Servicios

### **Windows PowerShell (Recomendado)**
- **Archivo**: `start-services.ps1`
- **Uso**: `.\start-services.ps1`
- **Características**:
  - Parámetros avanzados (`-SkipCleanup`, `-SkipKeycloakConfig`, `-Verbose`)
  - Manejo robusto de errores
  - Logs detallados
  - Verificación de requisitos

### **Windows CMD**
- **Archivo**: `start-services.bat`
- **Uso**: `start-services.bat`
- **Características**:
  - Comandos básicos de Docker
  - Configuración automática de Keycloak
  - Verificación de servicios

### **Linux/macOS**
- **Archivo**: `start-services.sh`
- **Uso**: `./start-services.sh`
- **Características**:
  - Detección automática de plataforma
  - Permisos de ejecución automáticos
  - Comandos multiplataforma

## 🛑 Scripts de Parada de Servicios

### **Windows PowerShell**
- **Archivo**: `stop-services.ps1`
- **Uso**: `.\stop-services.ps1`
- **Características**:
  - Parada limpia de todos los servicios
  - Limpieza de contenedores e imágenes
  - Logs de operación

### **Windows CMD**
- **Archivo**: `stop-services.bat`
- **Uso**: `stop-services.bat`
- **Características**:
  - Parada básica de servicios
  - Limpieza de contenedores

### **Linux/macOS**
- **Archivo**: `stop-services.sh`
- **Uso**: `./stop-services.sh`
- **Características**:
  - Parada completa de servicios
  - Limpieza del sistema

## 🔧 Scripts de Configuración

### **Configuración de Keycloak (PowerShell)**
- **Archivo**: `configure-keycloak-fixed.ps1`
- **Uso**: `.\configure-keycloak-fixed.ps1`
- **Propósito**: Configuración automática completa de Keycloak
- **Funcionalidades**:
  - Creación del realm `reto-micro`
  - Creación del cliente `spring-backend`
  - Creación del usuario `admin` con contraseña `admin`
  - Asignación de roles
  - Configuración de direct access grants

### **Configuración de Keycloak (Original)**
- **Archivo**: `configure-keycloak.ps1`
- **Uso**: `.\configure-keycloak.ps1`
- **Propósito**: Script original de configuración
- **Nota**: Mantenido para referencia histórica

## 🎯 Casos de Uso

### **Desarrollo Diario**
```powershell
cd scripts
.\start-services.ps1 -SkipCleanup  # Inicio rápido sin limpieza
# ... desarrollo ...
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

### **Configuración Inicial**
```powershell
cd scripts
.\start-services.ps1                # Iniciar servicios
Start-Sleep -Seconds 180           # Esperar inicialización de Keycloak
.\configure-keycloak-fixed.ps1     # Configurar Keycloak
```

## ⚙️ Parámetros de Scripts PowerShell

### **start-services.ps1**

| Parámetro | Descripción | Valor por Defecto |
|-----------|-------------|-------------------|
| `-SkipCleanup` | No limpiar contenedores existentes | `$false` |
| `-SkipKeycloakConfig` | No ejecutar configuración de Keycloak | `$false` |
| `-Verbose` | Mostrar logs detallados | `$false` |

### **Ejemplos de Uso**
```powershell
# Inicio básico
.\start-services.ps1

# Inicio rápido sin limpieza
.\start-services.ps1 -SkipCleanup

# Solo servicios, sin configuración de Keycloak
.\start-services.ps1 -SkipKeycloakConfig

# Con logs detallados
.\start-services.ps1 -Verbose

# Combinación de parámetros
.\start-services.ps1 -SkipCleanup -Verbose
```

## 🔍 Verificación de Scripts

### **Verificar Estado de Servicios**
```powershell
# Después de ejecutar start-services.ps1
docker-compose -f ../deployment/compose.yaml ps

# Ver logs en tiempo real
docker-compose -f ../deployment/compose.yaml logs -f
```

### **Verificar Configuración de Keycloak**
```powershell
# Después de ejecutar configure-keycloak-fixed.ps1
Invoke-WebRequest -Uri "http://localhost:8081/realms/reto-micro" -UseBasicParsing
```

## 🚨 Solución de Problemas

### **Script no se ejecuta**
- **Verificar permisos**: Ejecutar PowerShell como administrador
- **Verificar política de ejecución**: `Get-ExecutionPolicy`
- **Cambiar política**: `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`

### **Error de Docker**
- **Verificar Docker Desktop**: Asegurar que esté ejecutándose
- **Verificar Docker Compose**: `docker-compose --version`
- **Reiniciar Docker**: Reiniciar Docker Desktop

### **Error de configuración de Keycloak**
- **Verificar que Keycloak esté listo**: Esperar 2-3 minutos después del inicio
- **Verificar logs**: `docker-compose -f ../deployment/compose.yaml logs keycloak`
- **Reintentar**: Ejecutar script nuevamente

## 📊 Comparación de Scripts

| Característica | PowerShell | CMD | Bash |
|----------------|------------|-----|------|
| **Parámetros avanzados** | ✅ | ❌ | ❌ |
| **Manejo de errores** | ✅ | ❌ | ❌ |
| **Logs detallados** | ✅ | ❌ | ❌ |
| **Multiplataforma** | ❌ | ❌ | ✅ |
| **Configuración automática** | ✅ | ✅ | ✅ |

## 🔄 Mantenimiento de Scripts

### **Cuándo Actualizar**
- **Nuevos servicios**: Agregar a scripts de inicio/parada
- **Cambios en configuración**: Actualizar scripts de configuración
- **Mejoras en funcionalidad**: Agregar nuevos parámetros
- **Corrección de bugs**: Resolver problemas identificados

### **Cómo Actualizar**
1. **Probar cambios** en entorno de desarrollo
2. **Actualizar documentación** correspondiente
3. **Verificar compatibilidad** multiplataforma
4. **Actualizar este README** si es necesario

## 🎉 Estado de los Scripts

**✅ SCRIPTS COMPLETAMENTE FUNCIONALES**

- **Cobertura**: 100% de tareas automatizadas
- **Plataformas**: Windows, Linux, macOS
- **Funcionalidad**: Inicio, parada y configuración
- **Mantenimiento**: Actualización regular programada

---

**📝 Nota**: Los scripts PowerShell ofrecen la funcionalidad más avanzada. Para usuarios de Windows, se recomienda usar PowerShell en lugar de CMD. Los scripts Bash son ideales para entornos Unix/Linux.
