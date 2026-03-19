# 03 - Crear issue en GitLab

## Objetivo
Crear una incidencia (issue) en GitLab para rastrear la mejora de la aplicación. Las issues sirven para organizar el trabajo, asignar tareas y vincularlas con ramas y merge requests.

## Pasos

### 1. Ir a la sección de issues
En la interfaz web de GitLab (**http://localhost:8080/root/webapp**), haz clic en el menú izquierdo en **Issues** > **New issue** (o **List** y luego **New issue**).

### 2. Completar los datos del issue
1. **Title** (Título): `Añadir modo oscuro a la aplicación`
2. **Description** (Descripción): `Implementar un tema oscuro cambiando los colores del CSS. Prioridad: media.`
3. En **Labels**, haz clic en **Create label**:
   - **Name**: `mejora`
   - **Color**: verde (por ejemplo `#34D058` o selecciona un verde del selector)
   - Crea la etiqueta y asígnala al issue.
4. En **Assignee** (Asignado), asigna el issue a `root`.
5. Haz clic en **Create issue** (o **Submit issue**).

### 3. Anotar el número del issue
GitLab asignará un número al issue (por ejemplo **#1**). Guárdalo para usarlo al crear la rama y en el mensaje de commit.

## Comandos listos para copiar

Este paso se realiza íntegramente en la interfaz web de GitLab. No hay comandos de terminal.

## Resultado esperado
El issue aparece en la lista de issues del proyecto con su número (#1), título, descripción, etiqueta «mejora» y asignado a root.

## Checkpoint
✅ El issue #1 es visible en la lista de issues del proyecto.
