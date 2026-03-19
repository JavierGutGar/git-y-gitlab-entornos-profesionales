# Trabajo en paralelo en distintas ramas

## Objetivo

Simular desarrollo en paralelo: modificaciones distintas en ramas diferentes para ver cómo divergen los commits. Comprobarás que cada rama tiene su propio historial de cambios.

## Pasos

### 1. Cambia a la rama de nueva sección

```bash
git checkout feature/nueva-seccion
```

### 2. Añade una sección en index.html

Abre `index.html` y añade una nueva sección justo **después** de `</section>` de la sección `lista-tareas` y **antes** de `</main>`:

```html
        <section id="tareas-completadas">
            <h2>Tareas completadas</h2>
            <div id="completadas-container"></div>
        </section>
```

### 3. Haz commit en feature/nueva-seccion

```bash
git add index.html
git commit -m "Añadir sección de tareas completadas"
```

### 4. Cambia a la rama de estilos

```bash
git checkout feature/mejora-estilos
```

### 5. Modifica los estilos

Edita `css/estilos.css`:

- En la regla `header`: cambia `background-color` de `#2c3e50` a `#1a252f`.
- En la regla `.tarea`: añade `border-left: 4px solid #3498db;`.

### 6. Haz commit en feature/mejora-estilos

```bash
git add css/estilos.css
git commit -m "Mejorar estilos visuales"
```

### 7. Regresa a main y visualiza el grafo

```bash
git checkout main
git log --oneline --graph --all
```

## Resultado esperado

- La rama `feature/nueva-seccion` tiene la nueva sección de tareas completadas.
- La rama `feature/mejora-estilos` tiene el header más oscuro y el borde en las tareas.
- El grafo de `git log` muestra tres líneas: `main` y las dos ramas con commits distintos.

## Checkpoint

✅ Ejecuta `git log --oneline --graph --all`. El grafo debe mostrar las tres ramas con commits diferentes.
