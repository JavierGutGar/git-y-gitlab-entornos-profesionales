# Normas de Merge Request

## Objetivo

Subir la rama `feature/login` a GitLab y crear un Merge Request (MR) con un título y una descripción estructurados según las buenas prácticas.

## Pasos

### 1. Sube feature/login a GitLab

```bash
cd plataforma-web
git checkout feature/login
git push -u origin feature/login
```

### 2. Crea el Merge Request en GitLab

1. Accede a tu GitLab local: http://localhost:8080
2. Inicia sesión con: `root` / `Formacion2024!`
3. Abre el proyecto `equipo-desarrollo/plataforma-web`
4. Verás un banner sugiriendo crear un MR desde `feature/login`; haz clic en **Create merge request**
5. O ve a **Merge requests** → **New merge request** y selecciona:
   - Source: `feature/login`
   - Target: `develop`

### 3. Configura el título del MR

**Título (usa exactamente):**

```
feat(auth): Implementar formulario de login
```

### 4. Usa esta plantilla de descripción

Rellena la descripción del MR con la siguiente plantilla:

```markdown
## Descripción
Implementa el formulario de inicio de sesión con validación básica.

## Cambios realizados
- Nuevo archivo login.html con formulario
- Estilos específicos en login.css
- Documentación actualizada

## Issue relacionado
Closes #X

## Checklist
- [x] Código revisado
- [x] Estilos consistentes
- [x] Documentación actualizada
```

**Nota:** Sustituye `#X` por el número del issue si existe. Si no hay issue, elimina o comenta esa línea.

### 5. Buenas prácticas de Merge Request

1. **MRs pequeños y enfocados:** Un MR por funcionalidad o corrección.
2. **Descripciones claras:** Explica qué cambias, por qué y cómo validarlo.
3. **Vincula issues:** Usa `Closes #N` para cerrar automáticamente el issue al fusionar.
4. **Autorevisión previa:** Revisa tus propios cambios antes de pedir revisión.
5. **Checklist de calidad:** Usa una checklist para verificar cumplimiento antes de abrir el MR.
6. **Título descriptivo:** Aplica el mismo formato de commits convencionales (por ejemplo, `feat(auth): ...`).

## Resultado esperado

- Rama `feature/login` disponible en GitLab.
- MR creado con título `feat(auth): Implementar formulario de login`.
- Descripción con secciones: Descripción, Cambios realizados, Issue relacionado (si aplica) y Checklist.

## Checkpoint

✅ MR creado con título y descripción correctos. Comprueba en GitLab que el MR muestra la descripción completa y las secciones en formato markdown.
