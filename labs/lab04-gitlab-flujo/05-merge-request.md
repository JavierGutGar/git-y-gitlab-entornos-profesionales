# 05 - Crear merge request

## Objetivo
Crear un merge request (MR) para integrar la rama del modo oscuro en `main`. Aprenderás a solicitar la fusión de cambios y a revisar las diferencias en la interfaz de GitLab.

## Pasos

### 1. Abrir el formulario de merge request
Tras hacer push, GitLab puede mostrar un banner con **Create merge request**. Haz clic ahí.

Alternativamente, ve a **Merge Requests** > **New merge request**.

### 2. Configurar el merge request
1. **Source branch**: `1-modo-oscuro`
2. **Target branch**: `main`
3. **Title**: `Implementar modo oscuro`
4. **Description**:
   ```
   Closes #1

   ## Cambios
   - Tema oscuro en CSS
   - Clase dark-theme en body
   ```
5. **Assignee**: asigna el MR a `root`
6. Haz clic en **Create merge request**.

### 3. Revisar los cambios
En el merge request, abre la pestaña **Changes**. Revisa el diff: verás los cambios en `css/estilos.css` e `index.html` con colores que indican líneas añadidas o eliminadas.

## Comandos listos para copiar

Este paso se realiza íntegramente en la interfaz web de GitLab. No hay comandos de terminal.

## Resultado esperado
El merge request está abierto y muestra la descripción, los cambios en la pestaña **Changes** y el estado «Open».

## Checkpoint
✅ El merge request está abierto y muestra los cambios en la pestaña **Changes**.
