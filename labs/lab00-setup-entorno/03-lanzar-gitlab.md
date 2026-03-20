# Lanzar GitLab con init.sh

## Objetivo

Ejecutar el script `init.sh` que inicia GitLab en un contenedor Docker dentro del Codespace, y verificar que arranca correctamente.

## Pasos

### 1. Ejecuta el script de inicialización

El script se encuentra en `setup/init.sh`. Desde la raíz del repositorio, ejecuta:

```bash
bash setup/init.sh
```

O si no tienes permisos de ejecución:

```bash
bash setup/init.sh
```

### 2. Comprende qué hace el script

El script `init.sh` suele llevar a cabo tareas como:

- Levantar servicios con `docker compose` (GitLab y sus dependencias).
- Esperar a que GitLab esté listo (healthchecks o esperas).
- Mostrar la URL de acceso y las credenciales por defecto.

### 3. Espera a que GitLab termine de arrancar

- El script imprimirá mensajes en la terminal durante el arranque.
- Espera hasta ver la URL y las credenciales (usuario `root`, contraseña `Formacion2024!`).
- El proceso puede tardar varios minutos.

### 4. Si falla: resolución de problemas

**Ver los logs:**

```bash
docker compose logs -f
```

**Reiniciar los contenedores:**

```bash
docker compose down
docker compose up -d
```

**Comprobar el estado de los contenedores:**

```bash
docker compose ps
```

## Resultado esperado

- El script termina sin errores.
- Se muestra una URL de tipo `http://localhost:8080` o `https://gitlab-*.preview.app.github.dev`.
- Se muestran credenciales similares a: usuario `root`, contraseña `Formacion2024!`.

## Checkpoint

✅ El script termina correctamente y muestra la URL de acceso junto con las credenciales. No hay mensajes de error crítico al final de la ejecución.
