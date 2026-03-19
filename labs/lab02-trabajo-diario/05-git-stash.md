# Guardar cambios temporalmente con git stash

## Objetivo

Aprender a usar `git stash` para guardar cambios en curso temporalmente y poder cambiar de contexto sin perder el trabajo, recuperándolo después con `git stash pop`.

## Pasos

### 1. Comienza a modificar index.html

Abre `index.html` y añade una nueva sección (por ejemplo, antes del `</main>`):

```html
<section id="estadisticas">
    <h2>Estadísticas</h2>
    <p>En construcción...</p>
</section>
```

No hagas commit todavía.

### 2. Simula un cambio de contexto urgente

Imagina que debes atender otra tarea de inmediato y no puedes terminar ni commitear estos cambios. Guarda el trabajo temporalmente:

```bash
git stash
```

### 3. Comprueba que el árbol está limpio

```bash
git status
```

### 4. Realiza otra tarea pequeña

Edita el `README.md` (o créalo si no existe), añade algo simple como:

```markdown
# TaskManager Pro v2
Gestión de tareas para equipos.
```

Haz commit de este cambio:

```bash
git add README.md
git commit -m "Actualizar README"
```

### 5. Recupera los cambios guardados

```bash
git stash pop
```

### 6. Termina y commitea los cambios de index.html

Completa la sección de estadísticas si lo deseas y haz commit:

```bash
git add index.html
git commit -m "Añadir sección de estadísticas"
```

### 7. Verifica que el stash está vacío

```bash
git stash list
```

## Resultado esperado

- Tras `git stash`: los cambios desaparecen del árbol de trabajo; el directorio queda limpio.
- Tras `git stash pop`: los cambios vuelven a aparecer en los archivos.
- Los commits (README y sección de estadísticas) quedan en el historial.
- `git stash list` no muestra ninguna entrada guardada.

## Checkpoint

✅ Todos los cambios están commiteados. Ejecuta `git stash list` y verifica que está **vacío** (sin entradas). Comprueba con `git status` que el árbol de trabajo está limpio.
