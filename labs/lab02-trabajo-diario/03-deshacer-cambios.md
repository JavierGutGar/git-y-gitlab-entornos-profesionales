# Deshacer cambios con git restore

## Objetivo

Aprender a deshacer modificaciones no preparadas con `git restore` y a quitar archivos del staging con `git restore --staged`.

## Pasos

### 1. Modifica css/estilos.css

Abre `css/estilos.css` y cambia el color de fondo (por ejemplo, `background-color` del `body`):

```css
body {
    background-color: #f0f0f0;  /* o cualquier otro color */
}
```

### 2. Inspecciona el cambio

```bash
git diff css/estilos.css
```

### 3. Descarta el cambio en estilos.css

```bash
git restore css/estilos.css
```

### 4. Verifica que el archivo volvió al estado original

```bash
git status
cat css/estilos.css
```

### 5. Modifica js/app.js

Abre `js/app.js` y realiza algún cambio (por ejemplo, añade un comentario o modifica una línea).

### 6. Prepara js/app.js

```bash
git add js/app.js
```

### 7. Quita js/app.js del staging (sin descartar cambios)

```bash
git restore --staged js/app.js
```

### 8. Descarta los cambios en js/app.js

```bash
git restore js/app.js
```

## Resultado esperado

- Tras `git restore css/estilos.css`: `estilos.css` vuelve a su contenido original.
- Tras `git restore --staged js/app.js`: el archivo deja de estar preparado pero los cambios permanecen en el disco.
- Tras `git restore js/app.js`: los cambios en `app.js` se descartan por completo.
- El árbol de trabajo queda limpio.

## Checkpoint

✅ Ejecuta `git status` y verifica que muestra **working tree clean** (árbol de trabajo limpio); no debe haber archivos modificados ni en staging.
