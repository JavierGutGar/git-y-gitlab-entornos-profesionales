# Deshacer commits con git reset

## Objetivo

Aprender a deshacer commits recientes con `git reset`, comprendiendo las diferencias entre `--soft`, `--mixed` y `--hard`.

## Pasos

### 1. Crea un commit erróneo

Abre `js/app.js` y añade un comentario que simula un error:

```javascript
// ESTO ES UN ERROR
```

Guarda el archivo, prepáralo y haz commit:

```bash
git add js/app.js
git commit -m "Cambio temporal"
```

### 2. Revisa el historial

```bash
git log --oneline
```

### 3. Deshaz el último commit manteniendo los cambios preparados

```bash
git reset --soft HEAD~1
```

### 4. Comprueba el estado

```bash
git status
```

### 5. Quita el archivo del staging

```bash
git reset HEAD js/app.js
```

### 6. Descarta los cambios en el archivo

```bash
git restore js/app.js
```

### 7. Comprende los tres tipos de reset

- **`--soft`**: Deshace el commit pero **mantiene los cambios en staging**. Útil para corregir el mensaje o reorganizar commits.
- **`--mixed` (por defecto)**: Deshace el commit y **quita los cambios del staging**, pero los mantiene en el directorio de trabajo. Útil para deshacer y volver a preparar selectivamente.
- **`--hard`**: Deshace el commit y **elimina los cambios por completo** (staging y directorio de trabajo). ¡Peligroso!: los cambios se pierden de forma irreversible.

## Resultado esperado

- El commit erróneo desaparece del historial.
- Los cambios pasan a estar en staging (con `--soft`).
- Tras `git reset HEAD` y `git restore`: el árbol de trabajo queda limpio.
- `git log --oneline` muestra el historial correcto sin el commit erróneo.

## Checkpoint

✅ El commit erróneo ha desaparecido. Ejecuta `git log --oneline` y verifica que el historial es correcto, sin el commit que contenía "ESTO ES UN ERROR".
