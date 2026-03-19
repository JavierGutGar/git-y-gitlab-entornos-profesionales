# Merge sin conflicto

## Objetivo

Integrar la rama `feature/mejora-estilos` en `main` mediante merge. Al tocar archivos distintos, el merge será limpio y sin conflictos.

## Pasos

### 1. Asegúrate de estar en main

```bash
git checkout main
```

### 2. Fusiona feature/mejora-estilos en main

```bash
git merge feature/mejora-estilos
```

### 3. Visualiza el historial tras el merge

```bash
git log --oneline --graph
```

### 4. Comprueba los cambios integrados

Abre `css/estilos.css` y verifica:

- `header` con `background-color: #1a252f`
- `.tarea` con `border-left: 4px solid #3498db;`

## Resultado esperado

- Mensaje tipo `Merge made by the 'recursive' strategy`.
- El historial muestra un commit de merge.
- Los estilos de `feature/mejora-estilos` están en `main` sin modificar.

## Checkpoint

✅ El merge termina sin conflictos. `git log --oneline --graph` muestra un commit de merge con la rama `feature/mejora-estilos`.
