# ⚡ Scripts de Automatización - Reto Micro

## 📋 Descripción

Esta carpeta contiene todos los scripts de automatización para gestionar el proyecto **Reto Micro**. Los scripts están organizados por funcionalidad y diseñados para funcionar en múltiples plataformas.

**🎉 ESTADO ACTUAL: SCRIPTS CONSOLIDADOS Y FUNCIONANDO**

## 🚀 Scripts de Gestión de Servicios

### **Script Maestro (Recomendado)**

| Plataforma | Archivo | Uso | Características |
|------------|---------|-----|-----------------|
| **Windows CMD** | `manage-services.bat` | `.\manage-services.bat <acción>` | ✅ **SCRIPT MAESTRO** - Todas las operaciones desde un punto |
| **Linux/macOS** | `manage-services.sh` | `./manage-services.sh <acción>` | ✅ **SCRIPT MAESTRO** - Versión Bash equivalente |

**Acciones disponibles en el script maestro:**
- `start` - Iniciar todos los servicios ✅ **FUNCIONANDO**
- `stop` - Detener todos los servicios ✅ **FUNCIONANDO**
- `restart` - Reiniciar todos los servicios ✅ **FUNCIONANDO**
- `status` - Mostrar estado de los servicios ✅ **FUNCIONANDO**
- `verify` - Verificar sistema completo ✅ **FUNCIONANDO**
- `configure` - Configurar Keycloak ✅ **FUNCIONANDO**
- `logs` - Mostrar logs de servicios ✅ **FUNCIONANDO**
- `clean` - Limpiar recursos Docker ✅ **FUNCIONANDO**

### **Script de Inicio Rápido**

| Plataforma | Archivo | Uso | Características |
|------------|---------|-----|-----------------|
| **Windows CMD** | `quick-start.bat` | `.\quick-start.bat` | ✅ **INICIO RÁPIDO** - Para usuarios nuevos |
| **Linux/macOS** | `quick-start.sh` | `./quick-start.sh` | ✅ **INICIO RÁPIDO** - Versión Bash equivalente |

### **Scripts Especializados**

| Archivo | Propósito | Uso | Características |
|---------|-----------|-----|-----------------|
| `configure-keycloak-fixed.ps1` | **Configuración automática de Keycloak** | `.\configure-keycloak-fixed.ps1` | ✅ **RECOMENDADO** - Configuración completa |

## 🔧 Scripts de Configuración

### **Keycloak**

| Archivo | Propósito | Uso | Estado |
|---------|-----------|-----|--------|
| `configure-keycloak-fixed.ps1` | **Configuración automática completa** | `.\configure-keycloak-fixed.ps1` | ✅ **RECOMENDADO** |

**Funcionalidades del script:**
- ✅ Creación del realm `reto-micro`
- ✅ Creación del cliente `spring-backend`
- ✅ Creación del usuario `admin` con contraseña `admin`
- ✅ Asignación de roles y permisos
- ✅ Configuración de direct access grants

## 🔍 Scripts de Verificación

### **Verificación del Sistema**

| Archivo | Propósito | Uso | Características |
|---------|-----------|-----|-----------------|
| `manage-services.*` | **Verificación completa del sistema** | `.\manage-services.bat verify` | ✅ **CONSOLIDADO** - Verifica proyecto, servicios y persistencia |

## 🎯 Casos de Uso Recomendados

### **🚀 Uso del Script Maestro (Recomendado)**

#### **Windows CMD**
```cmd
cd scripts

# Inicio completo del sistema
.\manage-services.bat start

# Verificar estado
.\manage-services.bat status

# Configurar Keycloak (después de esperar 2-3 min)
.\manage-services.bat configure

# Verificar sistema completo
.\manage-services.bat verify

# Ver logs en tiempo real
.\manage-services.bat logs

# Parada al final del día
.\manage-services.bat stop
```

#### **Linux/macOS**
```bash
cd scripts

# Inicio completo del sistema
./manage-services.sh start

# Verificar estado
./manage-services.sh status

# Configurar Keycloak (después de esperar 2-3 min)
./manage-services.sh configure

# Verificar sistema completo
./manage-services.sh verify

# Ver logs en tiempo real
./manage-services.sh logs

# Parada al final del día
./manage-services.sh stop
```

### **⚡ Inicio Rápido para Usuarios Nuevos**

#### **Windows CMD**
```cmd
cd scripts
.\quick-start.bat  # Inicia todo automáticamente
```

#### **Linux/macOS**
```bash
cd scripts
./quick-start.sh  # Inicia todo automáticamente
```

### **🔧 Desarrollo Diario (Script Maestro)**
```cmd
# Windows CMD
cd scripts
.\manage-services.bat start    # Inicio completo
# ... desarrollo ...
.\manage-services.bat stop     # Parada al final del día

# Linux/macOS
cd scripts
./manage-services.sh start     # Inicio completo
# ... desarrollo ...
./manage-services.sh stop      # Parada al final del día
```

### **🐛 Debugging y Testing**
```cmd
# Windows CMD
cd scripts
.\manage-services.bat start         # Inicio completo con limpieza
# ... debugging ...
.\manage-services.bat verify        # Verificar sistema completo
.\manage-services.bat logs          # Ver logs para debugging
.\manage-services.bat stop          # Parada completa

# Linux/macOS
cd scripts
./manage-services.sh start          # Inicio completo con limpieza
# ... debugging ...
./manage-services.sh verify         # Verificar sistema completo
./manage-services.sh logs           # Ver logs para debugging
./manage-services.sh stop           # Parada completa
```

### **🎯 Presentación/Demo**
```cmd
# Windows CMD
cd scripts
.\manage-services.bat start         # Inicio limpio y completo
# ... demo ...
.\manage-services.bat verify        # Verificar que todo funciona
.\manage-services.bat status        # Mostrar estado final

# Linux/macOS
cd scripts
./manage-services.sh start          # Inicio limpio y completo
# ... demo ...
./manage-services.sh verify         # Verificar que todo funciona
./manage-services.sh status         # Mostrar estado final
```

### **⚙️ Configuración Inicial**
```cmd
# Windows CMD
cd scripts
.\manage-services.bat start         # Iniciar servicios
# Esperar 2-3 minutos para Keycloak
.\manage-services.bat configure     # Configurar Keycloak
.\manage-services.bat verify        # Verificar sistema completo

# Linux/macOS
cd scripts
./manage-services.sh start          # Iniciar servicios
# Esperar 2-3 minutos para Keycloak
./manage-services.sh configure      # Configurar Keycloak
./manage-services.sh verify         # Verificar sistema completo
```

## 📋 Parámetros de Scripts

### **Script Maestro (Todas las Plataformas)**

#### **CMD: manage-services.bat**
```cmd
.\manage-services.bat <acción>

Acciones:
  start     - Iniciar todos los servicios
  stop      - Detener todos los servicios
  restart   - Reiniciar todos los servicios
  status    - Mostrar estado de los servicios
  verify    - Verificar sistema completo
  configure - Configurar Keycloak
  logs      - Mostrar logs de servicios
  clean     - Limpiar recursos Docker

Ejemplos:
  .\manage-services.bat start
  .\manage-services.bat verify
  .\manage-services.bat configure
  .\manage-services.bat help
```

#### **Bash: manage-services.sh**
```bash
./manage-services.sh <acción>

Acciones:
  start     - Iniciar todos los servicios
  stop      - Detener todos los servicios
  restart   - Reiniciar todos los servicios
  status    - Mostrar estado de los servicios
  verify    - Verificar sistema completo
  configure - Configurar Keycloak
  logs      - Mostrar logs de servicios
  clean     - Limpiar recursos Docker

Ejemplos:
  ./manage-services.sh start
  ./manage-services.sh verify
  ./manage-services.sh configure
  ./manage-services.sh help
```

### **Script de Inicio Rápido (Todas las Plataformas)**

#### **CMD: quick-start.bat**
```cmd
.\quick-start.bat

# No requiere parámetros - inicio automático completo
```

#### **Bash: quick-start.sh**
```bash
./quick-start.sh

# No requiere parámetros - inicio automático completo
```

## 🔗 Enlaces Relacionados

- **Documentación principal**: `../docs/README.md`
- **Estructura del proyecto**: `../docs/PROJECT_STRUCTURE.md`
- **Configuración de despliegue**: `../deployment/README.md`
- **Guía de Keycloak**: `../docs/KEYCLOAK_SETUP.md`

## 🚨 Solución de Problemas

### **Error: "Docker no está instalado"**
```cmd
# Verificar Docker Desktop
docker --version
docker-compose --version

# Si no está instalado, descargar desde: https://www.docker.com/products/docker-desktop
```

### **Error: "Puertos ocupados"**
```cmd
# Verificar puertos en uso
netstat -an | findstr "80\|8081\|8083\|5433"

# Detener servicios y limpiar
.\manage-services.bat stop
```

### **Error: "Keycloak no responde"**
```cmd
# Esperar más tiempo para Keycloak
timeout /t 120

# Verificar logs
.\manage-services.bat logs
```

## 📝 Notas de Desarrollo

### **Requisitos del Sistema**
- **Docker Desktop**: Debe estar ejecutándose ✅ **VERIFICADO**
- **Puertos**: 80 (Backend), 8081 (Keycloak), 8083 (Frontend), 5433 (PostgreSQL) ✅ **VERIFICADO**
- **Red**: Los servicios se comunican a través de `microservices-network` ✅ **FUNCIONANDO**

### **Compatibilidad de Plataformas**
- **Windows CMD**: Funcionalidad básica equivalente, sin parámetros avanzados ✅ **FUNCIONANDO**
- **Linux/macOS**: Funcionalidad completa en entornos Unix/Linux ✅ **FUNCIONANDO**

### **Recomendaciones por Plataforma**
- **Windows**: Usar `manage-services.bat` para funcionalidad completa ✅ **RECOMENDADO**
- **Linux/macOS**: Usar `manage-services.sh` para funcionalidad completa ✅ **RECOMENDADO**
- **WSL**: Los scripts `.sh` funcionan perfectamente en Windows Subsystem for Linux ✅ **COMPATIBLE**

### **Diferencias entre Plataformas**
- **CMD/Bash**: Funcionalidad básica, sin parámetros avanzados, manejo simple de errores ✅ **IMPLEMENTADO**
- **Verificación de endpoints**: Disponible en ambas plataformas ✅ **FUNCIONANDO**
- **Configuración de Keycloak**: Funcionalidad completa en todas las plataformas ✅ **FUNCIONANDO**

## 🎉 **ESTADO ACTUAL: SCRIPTS CONSOLIDADOS Y FUNCIONANDO**

### **✅ Scripts Verificados y Funcionando:**

| Script | Plataforma | Estado | Funcionalidad |
|--------|------------|---------|---------------|
| **manage-services.bat** | Windows CMD | ✅ **FUNCIONANDO** | Todas las operaciones |
| **manage-services.sh** | Linux/macOS | ✅ **FUNCIONANDO** | Todas las operaciones |
| **quick-start.bat** | Windows CMD | ✅ **FUNCIONANDO** | Inicio rápido |
| **quick-start.sh** | Linux/macOS | ✅ **FUNCIONANDO** | Inicio rápido |

### **✅ Funcionalidades Verificadas:**
- **Inicio/parada de servicios**: Funcionando correctamente
- **Configuración de Keycloak**: Automática y verificada
- **Verificación del sistema**: Completa y operativa
- **Gestión de logs**: Acceso a todos los servicios
- **Limpieza de recursos**: Docker y contenedores

---

**📚 Para más información sobre el sistema completo, consulta `../README.md`**