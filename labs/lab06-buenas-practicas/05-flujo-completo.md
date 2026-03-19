# Flujo completo: de issue a release

## Objetivo

Ejecutar el flujo completo de trabajo desde la creación de un issue hasta la release etiquetada, integrando estrategia de ramas, commits convencionales, MR y fusión de develop en main con tag de versión.

## Pasos

### 1. Crea el issue en GitLab

1. Abre http://localhost:8080 y accede al proyecto `equipo-desarrollo/plataforma-web`.
2. Ve a **Issues** → **New issue**.
3. **Título:** `Añadir página de contacto`
4. **Etiqueta:** Añade la etiqueta `feature` (créala si no existe).
5. Descripción (opcional): *"Crear página de contacto con formulario y estilos básicos."*
6. Crea el issue y anota su número (por ejemplo, `#3`).

### 2. Crea la rama feature/contacto desde develop

```bash
cd plataforma-web
git checkout develop
git pull origin develop
git checkout -b feature/contacto
```

### 3. Implementa la página de contacto

Crea `contacto.html`:

```html
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Contacto - Plataforma Web</title>
  <link rel="stylesheet" href="contacto.css">
</head>
<body>
  <h1>Contacto</h1>
  <form>
    <label>Nombre: <input type="text" name="nombre"></label>
    <label>Email: <input type="email" name="email"></label>
    <label>Mensaje: <textarea name="mensaje"></textarea></label>
    <button type="submit">Enviar</button>
  </form>
</body>
</html>
```

Crea `contacto.css`:

```css
form { max-width: 400px; margin: 2rem auto; }
label, input, textarea, button { display: block; margin: 0.5rem 0; width: 100%; }
```

### 4. Commits siguiendo formato convencional

```bash
git add contacto.html
git commit -m "feat(contacto): añadir página de contacto"

git add contacto.css
git commit -m "style(contacto): añadir estilos del formulario de contacto"
```

### 5. Sube la rama y crea el MR

```bash
git push -u origin feature/contacto
```

En GitLab: **Merge requests** → **New merge request** (source: `feature/contacto`, target: `develop`).

**Título:** `feat(contacto): Añadir página de contacto`

**Descripción (plantilla):**

```markdown
## Descripción
Añade la página de contacto con formulario básico.

## Cambios realizados
- Nuevo archivo contacto.html
- Estilos en contacto.css

## Issue relacionado
Closes #3

## Checklist
- [x] Código revisado
- [x] Estilos aplicados
```

(Sustituye `#3` por el número real de tu issue.)

### 6. Revisa y aprueba el MR

1. Revisa los cambios en la pestaña **Changes**.
2. Aprueba el MR.
3. Fusiona en `develop` (con o sin squash, según prefieras para este lab).

### 7. Fusiona develop en main (release)

```bash
git checkout main
git pull origin main
git merge develop
```

### 8. Etiqueta la release

```bash
git tag -a v1.0.0 -m "Release v1.0.0"
```

### 9. Sube main y el tag a GitLab

```bash
git push origin main
git push origin v1.0.0
```

### 10. Visualiza el historial completo

```bash
git log --oneline --graph --all
```

### 11. Resumen de buenas prácticas aplicadas

| Práctica | Descripción |
|----------|-------------|
| Estrategia de ramas | GitFlow-lite: main, develop, feature/* |
| Commits convencionales | `tipo(scope): descripción` (feat, fix, style, docs, etc.) |
| MR descriptivos | Título claro, descripción estructurada, checklist, cierre de issues |
| Revisión de código | Comentarios en línea, solicitud de cambios, aprobación |
| Squash merge (opcional) | Historial limpio en develop |
| Tags de release | `v1.0.0` para marcar releases en main |

## Resultado esperado

- Issue creado y cerrado al fusionar el MR.
- Rama `feature/contacto` fusionada en `develop`.
- Rama `develop` fusionada en `main`.
- Tag `v1.0.0` visible en GitLab en la sección **Repository** → **Tags**.
- `git log --oneline --graph --all` muestra el flujo completo con ramas y tags.

## Checkpoint

✅ Flujo completo ejecutado: issue → rama → commits → MR → merge a develop → merge develop a main → tag v1.0.0. Verifica en GitLab que el tag aparece en la lista de tags del repositorio.
