# Generar un conflicto de merge

## Objetivo

Provocar un conflicto de merge modificando la misma línea del mismo archivo en dos ramas distintas. Aprenderás a reconocer cuándo Git no puede fusionar automáticamente.

## Pasos

### 1. Asegúrate de estar en main

```bash
git checkout main
```

### 2. Modifica el footer en main

Abre `index.html` y cambia la línea del footer. Busca:

```html
    <footer>
        <p>TaskManager Pro v1.0.0</p>
    </footer>
```

Sustituye por:

```html
    <footer>
        <p>TaskManager Pro v2.0.0 — Todos los derechos reservados</p>
    </footer>
```

### 3. Haz commit en main

```bash
git add index.html
git commit -m "Actualizar footer en main"
```

### 4. Cambia a feature/nueva-seccion

```bash
git checkout feature/nueva-seccion
```

### 5. Modifica el footer en la rama feature

Abre `index.html` y cambia **la misma línea** del footer por:

```html
    <footer>
        <p>TaskManager Pro v2.0.0 — Versión beta</p>
    </footer>
```

### 6. Haz commit en feature/nueva-seccion

```bash
git add index.html
git commit -m "Actualizar footer en feature"
```

### 7. Vuelve a main e intenta fusionar

```bash
git checkout main
git merge feature/nueva-seccion
```

### 8. Revisa el estado del repositorio

```bash
git status
```

## Resultado esperado

- Git muestra el mensaje: `CONFLICT (content): Merge conflict in index.html`.
- `git status` indica que `index.html` está "both modified".
- El merge queda en estado pendiente hasta resolver el conflicto.

## Checkpoint

✅ Ejecuta `git status`. Debes ver `both modified: index.html` o un mensaje equivalente que indique conflicto.
