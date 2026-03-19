# Múltiples commits

## Objetivo

Practicar el flujo de trabajo Git añadiendo varios archivos en commits separados, simulando el desarrollo incremental de un proyecto web.

## Pasos

### 1. Copia los archivos base del proyecto

Ejecuta para copiar la estructura del proyecto desde el dataset:

```bash
cp -r /workspace/dataset/app-base/* .
```

Esto copiará archivos como `index.html`, `css/estilos.css` y `js/app.js` a tu directorio actual.

### 2. Añade y commitea la página principal

```bash
git add index.html
git commit -m "Añadir página principal"
```

### 3. Añade y commitea los estilos

```bash
git add css/estilos.css
git commit -m "Añadir estilos"
```

### 4. Añade y commitea la lógica de la aplicación

```bash
git add js/app.js
git commit -m "Añadir lógica de aplicación"
```

## Resultado esperado

- Tres commits nuevos además del README inicial
- Cada commit contiene un único tipo de cambio (HTML, CSS o JavaScript)
- Historial lineal y ordenado que refleja el desarrollo incremental

## Checkpoint

✅ Ejecuta `git log` y verifica que muestra exactamente **4 commits** en total (1 del README + 3 nuevos):
- Añadir lógica de aplicación
- Añadir estilos
- Añadir página principal
- Añadir README inicial
