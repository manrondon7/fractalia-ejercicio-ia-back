# Guía de Ejecución (Windows + WSL) - Azeroth Market Watch

Este proyecto está optimizado para ejecutarse en **WSL (Windows Subsystem for Linux)** usando la distribución **Ubuntu**, lo que garantiza estabilidad y compatibilidad con Ruby on Rails y Redis.

## 1. Requisitos Previos en Windows
* **WSL2 Instalado**: Si no lo tienes, abre PowerShell como administrador y ejecuta:
  ```powershell
  wsl --install
  ```
* **Distribución Ubuntu**: Asegúrate de tener Ubuntu instalado desde la Microsoft Store o vía terminal.

## 2. Configuración del Entorno en WSL
Abre una terminal de WSL (Ubuntu) y ejecuta los siguientes comandos para preparar el sistema:

### A. Actualizar e Instalar Dependencias
```bash
# Entrar como root para evitar problemas de permisos
sudo apt-get update -y
sudo apt-get install -y ruby ruby-dev build-essential redis-server libssl-dev zlib1g-dev
```

### B. Instalar Bundler
```bash
gem install bundler --no-document
```

## 3. Ejecución del Proyecto

### Paso 1: Iniciar el servidor Redis
Redis debe estar corriendo para que la aplicación pueda almacenar los precios.
```bash
sudo service redis-server start
```

### Paso 2: Preparar la App (Solo la primera vez)
Navega a la carpeta del proyecto y carga las gemas:
```bash
# La ruta en WSL para tu disco C: suele ser /mnt/c/
cd /mnt/c/Users/manro/Projects/FractaliaIA/azeroth-backend

# Instalar gemas
bundle install
```

### Paso 3: Iniciar Rails
Lanza el servidor de desarrollo escuchando en todas las interfaces para que sea accesible desde Windows:
```bash
bundle exec rails s -b 0.0.0.0
```

## 4. Acceso desde Windows
Una vez que el servidor esté corriendo, puedes acceder desde tu navegador o herramientas de Windows (como Angular) en:
* **API URL**: `http://localhost:3000`
* **Health Check**: `http://localhost:3000/up`

---
*Nota: Si prefieres automatizar el arranque desde PowerShell en Windows, puedes usar:*
```powershell
wsl -d Ubuntu -u root bash -c "service redis-server start && cd /mnt/c/Users/manro/Projects/FractaliaIA/azeroth-backend && bundle exec rails s -b 0.0.0.0"
```
