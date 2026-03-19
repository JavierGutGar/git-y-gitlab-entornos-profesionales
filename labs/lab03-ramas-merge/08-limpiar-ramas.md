# Limpiar ramas fusionadas

## Objetivo

Eliminar ramas que ya han sido fusionadas en `main` para mantener el repositorio ordenado. Solo debe quedar la rama principal.

## Pasos

### 1. Borra las ramas fusionadas

Elimina todas las ramas de feature ya integradas en main:

```bash
git branch -d feature/nueva-seccion feature/mejora-estilos feature/config-update
```

### 2. Lista las ramas restantes

```bash
git branch
```

### 3. Por qué limpiar ramas

Mantener solo las ramas activas evita confusión y facilita localizar en qué rama trabajar. Las ramas ya fusionadas se pueden eliminar porque su contenido está en `main`.

## Resultado esperado

- Las tres ramas de feature se eliminan sin errores.
- `git branch` solo muestra `main`.
- El historial en main incluye todos los cambios integrados.

## Checkpoint

✅ Ejecuta `git branch`. Solo debe aparecer la rama `main`.
