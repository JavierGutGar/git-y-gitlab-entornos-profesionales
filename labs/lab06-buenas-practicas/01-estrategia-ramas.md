# Estrategia de ramas (GitFlow-lite)

## Objetivo

Implementar una estrategia de ramas GitFlow simplificada en el proyecto plataforma-web, creando las ramas principales y las ramas de funcionalidad siguiendo las convenciones.

## Pasos

### 1. Asegura que existe la rama develop

Navega al clon local del proyecto plataforma-web creado en el lab05 y verifica si la rama `develop` existe. Si no existe, créala desde `main`.

```bash
cd plataforma-web
git fetch origin
git branch -a
```

Si `develop` no existe:

```bash
git checkout main
git pull origin main
git checkout -b develop
git push -u origin develop
```

Si ya existe:

```bash
git checkout develop
git pull origin develop
```

### 2. Crea la rama feature/login desde develop

```bash
git checkout develop
git pull origin develop
git checkout -b feature/login
```

### 3. Crea la rama feature/dashboard desde develop

```bash
git checkout develop
git checkout -b feature/dashboard
```

### 4. Visualiza la estructura de ramas

```bash
git log --oneline --graph --all
```

### 5. Estructura de ramas (GitFlow-lite)

```
main ──────────────────────────────────────
  \
   develop ─────────────────────────────────
     \              \
      feature/      feature/
      login         dashboard
```

**Reglas de la estrategia:**

- **Features** se ramifican siempre desde `develop`.
- Solo `develop` se fusiona en `main` (releases).
- **Hotfixes** se ramifican desde `main` cuando hay correcciones urgentes en producción.
- Las ramas de feature se fusionan en `develop` mediante Merge Requests.

## Resultado esperado

- Rama `develop` existente (creada en lab05 o en este lab).
- Rama `feature/login` creada desde `develop`.
- Rama `feature/dashboard` creada desde `develop`.
- El comando `git log --oneline --graph --all` muestra la estructura ramificada con `main`, `develop` y las dos feature branches.

## Checkpoint

✅ Todas las ramas creadas siguen la estrategia: `main`, `develop`, `feature/login` y `feature/dashboard` visibles en `git branch -a` y en el grafo.
