# Merge vs rebase

## Objetivo

Comparar merge y rebase. El rebase reaplica los commits de una rama encima de otra, generando un historial más lineal. Aprenderás cuándo usar cada estrategia.

## Pasos

### 1. Crea y cambia a una rama nueva

```bash
git checkout -b feature/config-update
```

### 2. Modifica config.json

Abre `config.json` y añade la propiedad `"autor": "Equipo Dev"` dentro del objeto `"app"`:

```json
"app": {
  "nombre": "TaskManager Pro",
  "version": "1.0.0",
  "idioma": "es",
  "autor": "Equipo Dev"
}
```

### 3. Haz commit en feature/config-update

```bash
git add config.json
git commit -m "Añadir autor en config"
```

### 4. Cambia a main y haz un cambio

```bash
git checkout main
```

Edita `README.md` (añade una línea o un párrafo).

```bash
git add README.md
git commit -m "Actualizar README"
```

### 5. Vuelve a feature/config-update y haz rebase

```bash
git checkout feature/config-update
git rebase main
```

**¿Qué hace rebase?** Reaplica tus commits encima de la rama indicada (`main`). En lugar de crear un merge, reescribe la base de tu rama para que sea lineal con main.

### 6. Fusiona en main (fast-forward)

```bash
git checkout main
git merge feature/config-update
```

### 7. Visualiza el historial lineal

```bash
git log --oneline --graph
```

### 8. Cuándo usar merge vs rebase

- **Merge**: conserva el historial tal cual, creando commits de merge explícitos. Útil para ramas largas o públicas.
- **Rebase**: historial lineal, sin merges. Útil para ramas locales o antes de integrar.
- **Evita rebase** en ramas compartidas o ya publicadas: modifica el historial de commits.
- **Rebase** mantiene un historial más legible para ramas personales o de feature.

## Resultado esperado

- Tras `git rebase main`, los commits de `feature/config-update` quedan encima de main.
- Tras `git merge feature/config-update`, el merge es fast-forward y no se crea un commit de merge adicional.
- `git log --oneline --graph` muestra un historial prácticamente lineal.

## Checkpoint

✅ Ejecuta `git log --oneline --graph`. El historial debe ser lineal, sin ramas divergentes visibles.
