# 04 - Crear rama desde el issue

## Objetivo
Crear una rama asociada al issue, implementar el modo oscuro en la aplicación y subir los cambios a GitLab. Seguirás la convención de nombrar la rama según el número del issue.

## Pasos

### 1. Crear y cambiar a la rama
En la terminal, desde el directorio `webapp`:

```bash
git checkout -b 1-modo-oscuro
```

### 2. Modificar el archivo CSS
Edita `css/estilos.css` y aplica estos cambios:
- `body`: `background` a `#1a1a2e`, `color` a `#eee`
- `header`: `background` a `#16213e`
- `footer`: `color` a `#666`

### 3. Modificar el HTML
Edita `index.html` y añade la clase `dark-theme` al tag `<body>`:

```html
<body class="dark-theme">
```

### 4. Hacer commit con referencia al issue
```bash
git add .
git commit -m "Implementar modo oscuro - closes #1"
```

La palabra clave `closes #1` hará que GitLab cierre automáticamente el issue #1 al mergear.

### 5. Subir la rama a GitLab
```bash
git push origin 1-modo-oscuro
```

Cuando se solicite autenticación:
- **Usuario**: `root`
- **Contraseña**: `Formacion2024!`

### 6. Verificar en GitLab
Ve a **Repository** > **Branches** en la interfaz web y comprueba que la rama `1-modo-oscuro` aparece en la lista.

## Comandos listos para copiar

```bash
git checkout -b 1-modo-oscuro
# Editar css/estilos.css e index.html según los pasos anteriores
git add .
git commit -m "Implementar modo oscuro - closes #1"
git push origin 1-modo-oscuro
```

## Resultado esperado
La rama `1-modo-oscuro` existe en GitLab y contiene los cambios de modo oscuro. La rama figura en **Repository** > **Branches**.

## Checkpoint
✅ La rama `1-modo-oscuro` es visible en GitLab > Repository > Branches.
