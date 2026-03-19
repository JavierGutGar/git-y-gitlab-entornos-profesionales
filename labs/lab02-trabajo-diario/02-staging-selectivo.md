# Staging selectivo

## Objetivo

Practicar el staging selectivo: preparar y commitear archivos de forma individual para mantener commits atómicos y con mensajes precisos.

## Pasos

### 1. Prepara solo index.html

Añade únicamente `index.html` al área de staging:

```bash
git add index.html
```

### 2. Consulta el estado

```bash
git status
```

### 3. Revisa los cambios preparados

Visualiza solo los cambios que están en staging (index.html):

```bash
git diff --staged
```

### 4. Revisa los cambios no preparados

Visualiza solo los cambios que aún no están en staging (config.json):

```bash
git diff
```

### 5. Haz commit solo de index.html

```bash
git commit -m "Actualizar título a v2"
```

### 6. Prepara y commitea config.json por separado

```bash
git add config.json
git commit -m "Actualizar versión a 2.0.0 en config.json"
```

## Resultado esperado

- Tras `git add index.html`: `index.html` en verde (staged), `config.json` en rojo (unstaged).
- `git diff --staged` muestra solo el cambio de `index.html`.
- `git diff` muestra solo el cambio de `config.json`.
- Dos commits nuevos con mensajes distintos y cambios separados.

## Checkpoint

✅ Ejecuta `git log --oneline` y verifica que aparecen **2 nuevos commits** con los mensajes "Actualizar título a v2" y "Actualizar versión a 2.0.0 en config.json".
