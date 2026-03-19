# 06 - Revisar y mergear

## Objetivo
Revisar el merge request con un comentario, fusionar la rama en `main`, eliminar la rama fuente y verificar que el issue se cierra automáticamente por la palabra clave `closes #1`.

## Pasos

### 1. Añadir un comentario en los cambios
1. En el MR, ve a la pestaña **Changes**.
2. Localiza una línea de CSS (por ejemplo en `css/estilos.css`).
3. Haz clic en el icono de globo de comentario (💬) junto al número de línea.
4. Escribe: `Buen cambio de colores`
5. Haz clic en **Comment** o **Add comment**.

### 2. Ejecutar el merge
1. Vuelve a la pestaña **Overview** del merge request.
2. Opcionalmente, marca la casilla **Delete source branch when merge request is accepted**.
3. Haz clic en **Merge** (o **Merge when pipeline succeeds** si aparece; sin pipeline configurado, se fusiona de inmediato).
4. Confirma el merge.

### 3. Verificar el cierre del issue
Ve a **Issues**. El issue #1 debería aparecer como cerrado, gracias al mensaje `closes #1` del commit.

### 4. Actualizar la rama local main
En la terminal:

```bash
git checkout main
git pull
```

## Comandos listos para copiar

```bash
git checkout main
git pull
```

## Resultado esperado
La rama `1-modo-oscuro` se ha fusionado en `main`. La rama fuente se elimina si marcaste la opción. El issue #1 está cerrado. En local, `main` está actualizada con el tema oscuro.

## Checkpoint
✅ La rama `main` incluye los cambios del modo oscuro y el issue #1 está cerrado.
