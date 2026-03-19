# Resolver el conflicto de merge

## Objetivo

Resolver un conflicto de merge editando manualmente el archivo y entendiendo los marcadores de conflicto. Completarás el merge manteniendo una versión coherente del código.

## Pasos

### 1. Abre index.html y localiza los marcadores

Busca los marcadores de conflicto en el footer:

```
<<<<<<< HEAD
<p>TaskManager Pro v2.0.0 — Todos los derechos reservados</p>
=======
<p>TaskManager Pro v2.0.0 — Versión beta</p>
>>>>>>> feature/nueva-seccion
```

### 2. Interpreta cada parte

- **`<<<<<<< HEAD`**: versión de la rama actual (main).
- **`=======`**: separador entre las dos versiones.
- **`>>>>>>> feature/nueva-seccion`**: versión de la rama fusionada.

### 3. Resuelve el conflicto manualmente

Sustituye todo el bloque conflictivo (incluyendo los marcadores) por una versión combinada:

```html
<p>TaskManager Pro v2.0.0 — Todos los derechos reservados (Beta)</p>
```

Elimina **todos** los marcadores `<<<<<<<`, `=======` y `>>>>>>>`.

### 4. Añade el archivo y completa el merge

```bash
git add index.html
git commit
```

Si prefieres un mensaje explícito:

```bash
git commit -m "Resolver conflicto en footer"
```

### 5. Verifica el historial

```bash
git log --oneline --graph
```

### 6. Comprueba que no queden marcadores

Abre `index.html` y confirma que no existen `<<<<<<<`, `=======` ni `>>>>>>>`.

## Resultado esperado

- El conflicto queda resuelto; el footer muestra la versión combinada.
- El historial incluye un commit de merge.
- El archivo no contiene marcadores de conflicto.

## Cómo prevenir conflictos

Los conflictos son normales, pero puedes reducirlos:

- **Integra a menudo:** haz merge o rebase de `main` hacia tu rama con frecuencia. Cuanto más divergen las ramas, más conflictos habrá.
- **Ramas pequeñas y de corta duración:** trabaja en cambios pequeños y fusiona rápido.
- **Comunicación en equipo:** si dos personas van a editar el mismo archivo, coordinaos.
- **Divide los archivos:** un archivo de 1000 líneas genera más conflictos que varios archivos pequeños.

## Checkpoint

✅ El merge termina correctamente. No hay marcadores `<<<<<<<`, `=======` ni `>>>>>>>` en `index.html`.
