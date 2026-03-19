# Normas de commits convencionales

## Objetivo

Aplicar el formato de commits convencionales en la rama `feature/login`, creando tres commits bien formateados con mensajes descriptivos y siguiendo la estructura `tipo(scope): descripción`.

## Pasos

### 1. Formato de commits convencionales

Estructura: `tipo(scope): descripción`

**Tipos principales:**

| Tipo | Uso |
|------|-----|
| `feat` | Nueva funcionalidad |
| `fix` | Corrección de errores |
| `docs` | Cambios en documentación |
| `style` | Formato, estilos CSS, sin cambios de lógica |
| `refactor` | Refactorización de código |
| `test` | Añadir o modificar tests |
| `chore` | Tareas de mantenimiento, configuración |

### 2. Cambia a la rama feature/login

```bash
cd plataforma-web
git checkout feature/login
```

### 3. Crea login.html y haz el primer commit

Crea el archivo `login.html` con un formulario de login sencillo:

```html
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8">
  <title>Login - Plataforma Web</title>
</head>
<body>
  <form action="#" method="post">
    <label for="user">Usuario:</label>
    <input type="text" id="user" name="user" required>
    <label for="pass">Contraseña:</label>
    <input type="password" id="pass" name="pass" required>
    <button type="submit">Iniciar sesión</button>
  </form>
</body>
</html>
```

```bash
git add login.html
git commit -m "feat(auth): añadir formulario de inicio de sesión"
```

### 4. Crea login.css y haz el segundo commit

Crea el archivo `login.css` con estilos básicos para el formulario:

```css
form {
  max-width: 300px;
  margin: 2rem auto;
}
label, input, button {
  display: block;
  margin: 0.5rem 0;
}
```

```bash
git add login.css
git commit -m "style(auth): añadir estilos del formulario login"
```

### 5. Actualiza el README y haz el tercer commit

Añade o actualiza en el README la sección del módulo de autenticación:

```bash
# Edita README.md: añade una sección "Módulo de autenticación"
git add README.md
git commit -m "docs: documentar módulo de autenticación"
```

### 6. Verifica el historial de commits

```bash
git log --oneline
```

### 7. Reglas para buenos mensajes de commit

1. **Modo imperativo:** Usa verbos en presente imperativo ("añadir", "corregir", no "añadido" ni "corregiendo").
2. **Título máximo 50 caracteres:** Mantén el resumen conciso.
3. **Explica el porqué, no el qué:** El diff muestra qué cambió; el mensaje debe añadir contexto.
4. **Referencia issues cuando aplique:** Usa `Closes #123` o `Refs #45` para vincular con el issue.

## Resultado esperado

- Tres commits en `feature/login` con mensajes:
  - `feat(auth): añadir formulario de inicio de sesión`
  - `style(auth): añadir estilos del formulario login`
  - `docs: documentar módulo de autenticación`
- La salida de `git log --oneline` muestra estos mensajes bien formateados.

## Checkpoint

✅ Tres commits realizados siguiendo el formato convencional en la rama `feature/login`. Ejecuta `git log --oneline` y verifica que los mensajes cumplen el patrón `tipo(scope): descripción`.
