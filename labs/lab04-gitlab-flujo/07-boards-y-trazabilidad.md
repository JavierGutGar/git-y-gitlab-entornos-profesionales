# Boards, CI/CD y trazabilidad

## Objetivo

Conocer el tablero de Issues (Board) de GitLab, comprender la relación Issue → Commit → MR y entender cómo se integra la automatización CI/CD en el flujo de trabajo.

## Pasos

### 1. Accede al Board del proyecto

1. En GitLab, abre el proyecto **webapp**.
2. En el menú lateral, haz clic en **Issues** → **Boards**.
3. Verás un tablero Kanban con columnas por defecto: **Open** y **Closed**.

### 2. Crea etiquetas para organizar el trabajo

1. Ve a **Issues** → **Labels** → **New label**.
2. Crea las siguientes etiquetas:

| Etiqueta | Color |
|----------|-------|
| `Por hacer` | Azul |
| `En progreso` | Naranja |
| `En revisión` | Amarillo |
| `Hecho` | Verde |

### 3. Configura el Board con las etiquetas

1. Vuelve a **Issues** → **Boards**.
2. Haz clic en **Create list** (o el botón `+` junto a las columnas).
3. Selecciona la etiqueta `Por hacer` y crea la lista.
4. Repite para `En progreso` y `En revisión`.
5. Ahora tienes un tablero con columnas: **Open** | **Por hacer** | **En progreso** | **En revisión** | **Closed**.

### 4. Crea un issue y muévelo por el tablero

1. Crea un nuevo issue: **Issues** → **New Issue**.
   - Título: "Mejorar la página de inicio"
   - Etiqueta: `Por hacer`
2. En el Board, verás el issue en la columna **Por hacer**.
3. Arrastra el issue a **En progreso** (esto cambia la etiqueta automáticamente).

### 5. Trazabilidad: Issue → Commit → MR

La cadena de trazabilidad en GitLab conecta todo el flujo:

```
Issue #2 "Mejorar la página de inicio"
    ↓ (se crea rama)
Rama: 2-mejorar-pagina-inicio
    ↓ (se hacen commits)
Commit: "feat: mejorar cabecera - relates #2"
    ↓ (se crea MR)
Merge Request: "Mejorar página de inicio - Closes #2"
    ↓ (se fusiona)
Issue #2 se cierra automáticamente
```

- Usa `relates #N` en commits para **vincular** sin cerrar.
- Usa `Closes #N` o `Fixes #N` en la descripción del MR para **cerrar automáticamente** al fusionar.

### 6. CI/CD en el flujo de trabajo (visión general)

GitLab permite automatizar tareas cuando se hace push o se crea un MR. Esto se llama **CI/CD (Integración Continua / Despliegue Continuo)**.

Aunque no vamos a configurar pipelines en este curso, es importante saber cómo encajan:

```
Push a rama ──► Pipeline CI se ejecuta automáticamente
                  ├── Tests automáticos
                  ├── Análisis de código
                  └── Build del proyecto
                        ↓
MR muestra: "Pipeline passed ✅" o "Pipeline failed ❌"
                        ↓
Solo se permite fusionar si el pipeline pasa
```

- Los pipelines se definen en un archivo `.gitlab-ci.yml` en la raíz del proyecto.
- El botón "Merge when pipeline succeeds" en los MR permite fusionar automáticamente cuando el pipeline pasa.
- Esto asegura que el código que llega a `main` siempre ha pasado las verificaciones.

## Resultado esperado

- El tablero Board muestra las columnas personalizadas con etiquetas.
- Comprendes la cadena de trazabilidad Issue → Commit → MR.
- Conoces el papel de CI/CD en el flujo, aunque no lo configures en este curso.

## Checkpoint

✅ El Board tiene columnas personalizadas y puedes mover issues entre ellas. Puedes explicar cómo un commit se vincula a un issue y cómo un MR puede cerrar un issue automáticamente.
