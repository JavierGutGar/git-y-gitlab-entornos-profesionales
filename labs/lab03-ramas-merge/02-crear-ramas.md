# Crear y cambiar entre ramas

## Objetivo

Crear ramas nuevas, cambiar entre ellas y entender la sintaxis básica. Dominarás `git branch` para crear ramas y `git checkout` o `git switch` para cambiar de rama.

## Pasos

### 1. Crea una rama nueva

Crea la rama `feature/nueva-seccion` sin cambiar a ella:

```bash
git branch feature/nueva-seccion
```

### 2. Lista las ramas

Verifica que la rama se creó correctamente:

```bash
git branch
```

### 3. Cambia a la rama

Usa `git checkout` o la alternativa moderna `git switch`:

```bash
git checkout feature/nueva-seccion
```

O con `git switch`:

```bash
git switch feature/nueva-seccion
```

### 4. Crea y cambia en un solo comando

Crea la rama `feature/mejora-estilos` y cámbiate a ella de una vez:

```bash
git checkout -b feature/mejora-estilos
```

### 5. Lista las ramas otra vez

Observa el asterisco `*` que marca la rama actual:

```bash
git branch
```

### 6. Vuelve a main

Regresa a la rama principal:

```bash
git checkout main
```

## Resultado esperado

- Tres ramas listadas: `main`, `feature/nueva-seccion`, `feature/mejora-estilos`.
- El asterisco indica la rama activa; al terminar debe estar en `main`.
- Puedes cambiar entre ramas sin errores.

## Checkpoint

✅ Ejecuta `git branch`. Debes ver las tres ramas y el asterisco en `main`.
