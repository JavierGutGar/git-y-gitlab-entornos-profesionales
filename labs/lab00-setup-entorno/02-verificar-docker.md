# Verificar Docker en Codespaces

## Objetivo

Comprobar que Docker está instalado y en ejecución dentro del Codespace. Docker es una plataforma que permite crear, ejecutar y gestionar contenedores (entornos aislados y portables para aplicaciones).

## Pasos

### 1. Comprueba la versión de Docker

Ejecuta en la terminal:

```bash
docker --version
```

### 2. Comprueba que el daemon de Docker está en ejecución

Ejecuta:

```bash
docker ps
```

Este comando lista los contenedores activos. Si Docker funciona, mostrará una tabla (aunque esté vacía).

### 3. Verifica Docker Compose

Ejecuta:

```bash
docker compose version
```

## Resultado esperado

- `docker --version` muestra algo similar a `Docker version 24.x.x, build xxxxx`.
- `docker ps` muestra una tabla con columnas CONTAINER ID, IMAGE, COMMAND, etc., sin errores.
- `docker compose version` muestra la versión de Docker Compose (p. ej. `Docker Compose version v2.x.x`).

## Checkpoint

✅ `docker ps` se ejecuta sin errores y muestra una tabla de contenedores (puede estar vacía). No debe aparecer ningún mensaje como "Cannot connect to the Docker daemon".
