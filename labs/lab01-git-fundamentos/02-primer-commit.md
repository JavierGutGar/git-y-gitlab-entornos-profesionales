# Primer commit

## Objetivo

Crear tu primer archivo, añadirlo al área de preparación (staging) y realizar tu primer commit en Git.

## Pasos

### 1. Crea el archivo README.md

Crea un archivo README con contenido básico. Puedes usar:

```bash
echo "# Mi Proyecto" > README.md
echo "" >> README.md
echo "Descripción del proyecto." >> README.md
```

O créalo manualmente con el contenido que prefieras.

### 2. Verifica el estado (archivo sin seguimiento)

Ejecuta:

```bash
git status
```

Verás que `README.md` aparece como archivo no rastreado (untracked).

### 3. Añade el archivo al área de preparación

Ejecuta:

```bash
git add README.md
```

### 4. Verifica el estado (archivo preparado)

Ejecuta de nuevo:

```bash
git status
```

Verás que `README.md` aparece en verde como "Changes to be committed" (cambios preparados para commit).

### 5. Realiza el commit

Ejecuta:

```bash
git commit -m "Añadir README inicial"
```

### 6. Verifica el estado final

Ejecuta:

```bash
git status
```

El árbol de trabajo debe estar limpio (working tree clean).

## Resultado esperado

- Tras `git add`: el archivo aparece en el área de staging
- Tras `git commit`: se muestra un mensaje de confirmación con el hash del commit
- Tras el último `git status`: mensaje "nothing to commit, working tree clean"

## Checkpoint

✅ Ejecuta `git log` y verifica que muestra exactamente 1 commit con el mensaje "Añadir README inicial"
