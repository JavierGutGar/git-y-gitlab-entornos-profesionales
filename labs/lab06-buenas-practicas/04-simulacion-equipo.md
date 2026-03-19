# Simulación de flujo de equipo

## Objetivo

Simular un ciclo completo de revisión de código (developer → reviewer → developer → reviewer) con una sola persona asumiendo ambos roles, aplicando comentarios, cambios y aprobación hasta la fusión con squash.

## Pasos

### 1. Rol: Developer — Implementa el dashboard

Cambia a la rama `feature/dashboard` e implementa el dashboard:

```bash
cd plataforma-web
git checkout feature/dashboard
```

Crea `dashboard.html`:

```html
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Dashboard - Plataforma Web</title>
  <link rel="stylesheet" href="dashboard.css">
</head>
<body>
  <header>Dashboard</header>
  <main>
    <section>Bienvenido al panel de control</section>
  </main>
</body>
</html>
```

Crea `dashboard.css`:

```css
body { font-family: sans-serif; }
header { background: #333; color: white; padding: 1rem; }
main { padding: 2rem; }
```

Commits siguiendo convenciones:

```bash
git add dashboard.html
git commit -m "feat(dashboard): añadir layout básico del panel"

git add dashboard.css
git commit -m "style(dashboard): añadir estilos del panel"
```

Sube la rama y crea el MR:

```bash
git push -u origin feature/dashboard
```

En GitLab: **Merge requests** → **New merge request** (source: `feature/dashboard`, target: `develop`). Añade título y descripción descriptivos.

### 2. Rol: Reviewer — Revisa y solicita cambios

1. Entra en el MR de `feature/dashboard` en GitLab (http://localhost:8080).
2. Ve a la pestaña **Changes**.
3. Añade un comentario en línea en `dashboard.css`:
   - Haz clic en el número de línea junto a la regla que quieras comentar.
   - Escribe: *"Considera usar variables CSS para los colores"*.
4. Marca el MR como **Request changes** (o deja comentarios que impliquen cambios).

### 3. Rol: Developer — Aplica las sugerencias

Vuelve a la rama local y modifica `dashboard.css` usando variables CSS:

```css
:root {
  --color-bg-dark: #333;
  --color-text-light: white;
}
body { font-family: sans-serif; }
header { background: var(--color-bg-dark); color: var(--color-text-light); padding: 1rem; }
main { padding: 2rem; }
```

```bash
git add dashboard.css
git commit -m "refactor(dashboard): aplicar sugerencias de revisión"
git push
```

### 4. Rol: Reviewer — Aprueba y fusiona

1. Vuelve al MR en GitLab.
2. Revisa los nuevos cambios; aprueba el MR.
3. Fusiona usando la opción **Squash commits when merging**.
4. Haz clic en **Merge**.

### 5. Verifica el historial tras el squash merge

En tu clon local:

```bash
git checkout develop
git pull origin develop
git log --oneline --graph
```

Verás un único commit de squash en lugar de varios commits individuales.

## Resultado esperado

- MR creado con dos commits iniciales.
- Comentario de revisión en la línea de estilos.
- Nuevo commit aplicando la sugerencia.
- MR fusionado con squash; en `develop` aparece un solo commit que resume los cambios del dashboard.
- Historial limpio en `git log`.

## Checkpoint

✅ MR fusionado tras el ciclo de revisión. En `develop` el historial muestra un commit único para el dashboard (squash merge). El MR está cerrado y fusionado en GitLab.
