# 01 - Crear proyecto en GitLab

## Objetivo
Crear un proyecto nuevo en la interfaz web de GitLab y clonarlo localmente para trabajar con él. Aprenderás el flujo inicial de configuración de un repositorio remoto.

## Pasos

### 1. Acceder a la interfaz web de GitLab
Abre el navegador y ve a **http://localhost:8080** (accesible mediante el reenvío de puertos de Codespaces si trabajas en ese entorno).

### 2. Crear un nuevo proyecto
1. Haz clic en **New project** (o **Crear proyecto**).
2. Selecciona **Create blank project**.
3. Configura el proyecto:
   - **Project name**: `webapp`
   - **Project URL** / namespace: `root`
   - **Visibility**: `Public`
   - Marca la opción **Initialize repository with a README**
4. Haz clic en **Create project**.

### 3. Obtener la URL de clonado
En la página del proyecto creado, copia la **Clone URL** en formato HTTPS. Será similar a: `http://localhost:8080/root/webapp.git`

### 4. Clonar el repositorio localmente
En la terminal, ejecuta:

```bash
git clone http://localhost:8080/root/webapp.git
cd webapp
```

Cuando se solicite autenticación:
- **Usuario**: `root`
- **Contraseña**: `Formacion2024!`

### 5. Verificar la configuración del remoto
```bash
git remote -v
```

## Comandos listos para copiar

```bash
git clone http://localhost:8080/root/webapp.git
cd webapp
git remote -v
```

## Resultado esperado
Deberías ver el repositorio clonado en tu máquina local y la salida de `git remote -v` mostrará la URL de GitLab como remoto `origin`:

```
origin  http://localhost:8080/root/webapp.git (fetch)
origin  http://localhost:8080/root/webapp.git (push)
```

## Checkpoint
✅ Dentro del repositorio clonado, `git remote -v` muestra la URL de GitLab correcta.
