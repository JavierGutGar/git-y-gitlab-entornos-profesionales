# Git y GitLab en Entornos Profesionales

Curso 100% práctico para aprender Git y GitLab desde cero, trabajando con un entorno real de GitLab en Docker.

---

## Requisitos previos

- Cuenta de GitHub (gratuita)
- Navegador web moderno
- No se necesita instalar nada en tu equipo

---

## Cómo empezar

### 1. Haz un fork de este repositorio

1. Haz clic en el botón **Fork** en la esquina superior derecha de esta página.
2. Selecciona tu cuenta como destino.
3. Espera a que se complete el fork.

### 2. Abre GitHub Codespaces

1. En **tu fork**, haz clic en el botón verde **Code**.
2. Selecciona la pestaña **Codespaces**.
3. Haz clic en **Create codespace on main**.
4. Espera a que el entorno se construya (la primera vez tarda 3-5 minutos).

### 3. Arranca GitLab

Una vez dentro del Codespace, abre una terminal y ejecuta:

```bash
bash setup/init.sh
```

Este script:
- Arranca GitLab CE en Docker
- Espera a que esté completamente listo
- Muestra la URL y las credenciales de acceso

> **Nota:** GitLab tarda entre 2 y 5 minutos en arrancar completamente. El script espera automáticamente.

### 4. Accede a GitLab

- Abre la pestaña **Ports** en la parte inferior de VS Code.
- Busca el puerto **8080** y haz clic en el icono del globo para abrir GitLab en el navegador.
- Credenciales por defecto:
  - **Usuario:** `root`
  - **Contraseña:** se muestra en la terminal al ejecutar `init.sh`

---

## Estructura del curso

| Lab | Tema | Descripción |
|-----|------|-------------|
| **Lab 00** | Setup del entorno | Preparar Codespace y GitLab |
| **Lab 01** | Git fundamentos | Modelo distribuido, init, commit, log, identidad |
| **Lab 02** | Trabajo diario | Áreas y estados, add, diff, restore, reset, stash, .gitignore |
| **Lab 03** | Ramas y merge | Ramas como punteros, conflictos, merge vs rebase |
| **Lab 04** | GitLab flujo | Issues, MR, revisión, merge, boards, CI/CD |
| **Lab 05** | GitLab admin | Grupos, subgrupos, roles, ramas protegidas, plantillas |
| **Lab 06** | Buenas prácticas | Estrategias, errores comunes, antipatrones, transición SVN |

---

## Cómo seguir los labs

1. Navega a la carpeta `labs/` en el explorador de archivos.
2. Abre el laboratorio correspondiente (ej: `lab00-setup-entorno/`).
3. Sigue los archivos **en orden numérico** (`01-...`, `02-...`, `03-...`).
4. Cada archivo tiene instrucciones paso a paso. Ejecútalas en la terminal.

> **Importante:** Completa cada lab en orden. Cada uno construye sobre el anterior.

---

## Consejos

- Si GitLab deja de responder, reinícialo con: `docker compose -f .devcontainer/docker-compose.yml restart gitlab`
- Si necesitas empezar de cero: `docker compose -f .devcontainer/docker-compose.yml down -v && bash setup/init.sh`
- Los archivos en `dataset/app-base/` son el proyecto base que usarás en varios labs.

---

## Soporte

Si encuentras algún problema con el entorno, revisa primero el `lab00-setup-entorno/` donde se detallan los pasos de verificación y solución de problemas comunes.
