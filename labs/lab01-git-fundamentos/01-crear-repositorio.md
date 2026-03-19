# Crear un repositorio Git

## Objetivo

Inicializar un repositorio Git vacío en un nuevo directorio y comprender la estructura básica que Git crea automáticamente.

## Pasos

### 1. Crea el directorio del proyecto

Ejecuta el siguiente comando para crear un directorio llamado `mi-proyecto` en `/workspace`:

```bash
mkdir -p /workspace/mi-proyecto
cd /workspace/mi-proyecto
```

### 2. Inicializa el repositorio Git

Ejecuta el comando de inicialización:

```bash
git init
```

**¿Qué es `.git`?** Es la carpeta oculta donde Git almacena todo el historial, configuraciones y metadatos del repositorio; es el "corazón" de tu control de versiones.

### 3. Verifica el estado del repositorio

Ejecuta para ver el estado actual:

```bash
git status
```

## Resultado esperado

- El comando `git init` mostrará algo como: `Initialized empty Git repository in /workspace/mi-proyecto/.git/`
- El comando `git status` mostrará que estás en la rama `main`, con el mensaje indicando que no hay commits todavía (no hay nada para hacer commit)

## Checkpoint

✅ Ejecuta `git status` y verifica que muestra:
- `On branch main`
- `No commits yet` (o similar indicando que no hay commits)
