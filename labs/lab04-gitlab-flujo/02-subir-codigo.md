# 02 - Subir código al proyecto

## Objetivo
Copiar los archivos base de la aplicación en el repositorio, hacer commit y subirlos a GitLab mediante `git push`. Aprenderás el flujo básico de envío de cambios al remoto.

## Pasos

### 1. Copiar los archivos base de la aplicación
Desde el directorio `webapp`, ejecuta:

```bash
cp -r /workspace/dataset/app-base/* .
```

### 2. Añadir los archivos al índice de Git
```bash
git add .
```

### 3. Crear el commit
```bash
git commit -m "Subir aplicación base"
```

### 4. Subir los cambios a GitLab
```bash
git push origin main
```

Cuando se solicite autenticación:
- **Usuario**: `root`
- **Contraseña**: `Formacion2024!`

**Nota**: `git push origin main` envía los commits de tu rama local `main` al remoto `origin`, sincronizando el repositorio en el servidor con tu trabajo local.

### 5. Verificar en la interfaz web de GitLab
Abre **http://localhost:8080/root/webapp** y comprueba que los archivos del proyecto son visibles en el árbol de archivos.

## Comandos listos para copiar

```bash
cp -r /workspace/dataset/app-base/* .
git add .
git commit -m "Subir aplicación base"
git push origin main
```

## Resultado esperado
Los archivos de la aplicación base aparecen en el repositorio de GitLab. Al navegar por el proyecto en la web, verás la estructura de archivos (por ejemplo `index.html`, `css/estilos.css`, etc.) junto con el README inicial.

## Checkpoint
✅ Los archivos son visibles en la interfaz web de GitLab.
