# Configurar proyecto

## Objetivo

Ajustar la descripción, rama predeterminada, visibilidad de secciones y opciones de Merge Requests del proyecto **plataforma-web**.

## Pasos

### 1. Configurar General

1. Ve a **plataforma-web** > **Settings** > **General**.
2. Expande **General project settings**.
3. Configura:
   - **Project description:** `Plataforma web del equipo de desarrollo`
   - **Default branch:** selecciona `develop`
4. Expande **Visibility, project features, permissions**.
5. Activa **Issues** y **Merge Requests**.
6. Desactiva **Wiki** y **Snippets**.
7. Haz clic en **Save changes**.

### 2. Configurar Merge Requests

1. Ve a **Settings** > **Merge Requests**.
2. En **Merge method**, selecciona **Merge commit with semi-linear history**.
3. Activa **Delete source branch when merge request is accepted**.
4. Activa **Squash commits when merging**.
5. Haz clic en **Save changes**.

### Explicación de las opciones

| Configuración                           | Descripción breve                                                                 |
|----------------------------------------|------------------------------------------------------------------------------------|
| Project description                    | Descripción visible en la página principal del proyecto.                          |
| Default branch                         | Rama que se muestra por defecto al abrir el repositorio.                          |
| Issues / Merge Requests activados      | Muestra las secciones de issues y MRs en la navegación del proyecto.              |
| Wiki / Snippets desactivados           | Oculta las secciones Wiki y Snippets para simplificar la interfaz.                |
| Merge commit with semi-linear history  | Crea un merge commit lineal; evita fusiones con historial no lineal.               |
| Delete source branch by default        | Borra automáticamente la rama origen tras fusionar el MR.                          |
| Squash commits by default              | Fusiona los commits del MR en uno solo para mantener un historial más limpio.     |

## Comandos listos para copiar

No se requieren comandos en esta actividad; todo se realiza desde la interfaz web de GitLab.

## Resultado esperado

- La descripción del proyecto es "Plataforma web del equipo de desarrollo".
- La rama predeterminada es `develop`.
- Issues y Merge Requests están visibles; Wiki y Snippets están desactivados.
- El método de merge es "Merge commit with semi-linear history".
- "Delete source branch" y "Squash commits" están activados por defecto.

## Checkpoint

✅ Todas las configuraciones del proyecto se han guardado correctamente y se pueden comprobar en la interfaz.
