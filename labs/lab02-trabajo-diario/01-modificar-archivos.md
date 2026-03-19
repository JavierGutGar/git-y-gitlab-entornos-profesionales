# Modificar archivos y ver cambios

## Objetivo

Aprender a modificar archivos existentes y a inspeccionar los cambios con `git status` y `git diff`, comprendiendo qué son los cambios sin preparar (unstaged).

## Pasos

### 1. Ubícate en el directorio del proyecto

Asegúrate de estar en el directorio `mi-proyecto` creado en lab01:

```bash
cd /workspace/mi-proyecto
```

### 2. Modifica index.html

Abre `index.html` y cambia el título a **TaskManager Pro v2**. Busca la etiqueta `<title>` y reemplaza su contenido:

```html
<title>TaskManager Pro v2</title>
```

### 3. Modifica config.json

Abre `config.json` y cambia la versión a `"2.0.0"` dentro del objeto `app`:

```json
"version": "2.0.0"
```

### 4. Consulta el estado del repositorio

```bash
git status
```

### 5. Inspecciona los cambios realizados

```bash
git diff
```

### 6. Comprende los cambios sin preparar

**¿Qué son los cambios sin preparar (unstaged)?** Son modificaciones en archivos que Git ha detectado pero que aún no has añadido al área de preparación (staging); por tanto, no se incluirán en el próximo commit hasta que ejecutes `git add`.

## Resultado esperado

- `git status` muestra **2 archivos modificados** (`index.html` y `config.json`).
- `git diff` muestra las diferencias: el cambio del título en el HTML y el cambio de versión en el JSON.
- Los archivos aparecen como "modified" y en rojo (no preparados).

## Checkpoint

✅ Ejecuta `git diff` y verifica que muestra las **2 modificaciones**: el título en `index.html` y la versión en `config.json`.
