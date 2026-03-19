# Configurar identidad en Git

## Objetivo

Configurar tu nombre y correo electrónico en Git para que queden asociados a todos tus commits. Esta identidad es obligatoria y visible en el historial.

## Pasos

### 1. Configura tu nombre

Ejecuta sustituyendo "Tu Nombre" por tu nombre real:

```bash
git config --global user.name "Tu Nombre"
```

### 2. Configura tu correo electrónico

Ejecuta sustituyendo "tu@email.com" por tu correo:

```bash
git config --global user.email "tu@email.com"
```

### 3. Lista toda la configuración

Para ver la configuración actual de Git:

```bash
git config --list
```

### 4. ¿Por qué importa la identidad?

Cada commit registra quién lo realizó (nombre y email). Esta información:
- Identifica al autor en el historial del proyecto
- Es necesaria para colaborar en repositorios remotos (GitLab, GitHub, etc.)
- Permite contactar a los contribuidores

**Nota:** Usa el mismo email que en tu cuenta de GitLab si vas a hacer push a proyectos allí.

## Resultado esperado

- `git config --list` mostrará entre otras líneas: `user.name=Tu Nombre` y `user.email=tu@email.com`
- Los nuevos commits usarán automáticamente esta identidad

## Checkpoint

✅ Ejecuta y verifica que muestra el nombre que configuraste:

```bash
git config user.name
```
