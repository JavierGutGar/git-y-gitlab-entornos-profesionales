# Las tres áreas y los cuatro estados

## Objetivo

Comprender las tres áreas de trabajo de Git y los cuatro estados posibles de un archivo antes de empezar a trabajar con el flujo diario.

## Pasos

### 1. Las tres áreas de Git

Git organiza tu trabajo en tres áreas:

```
┌─────────────────┐    git add    ┌─────────────────┐   git commit   ┌─────────────────┐
│   Directorio    │ ───────────►  │   Staging Area   │ ────────────► │   Repositorio   │
│   de trabajo    │               │  (Área de        │               │   (.git/)       │
│   (Working Dir) │  ◄─────────── │   preparación)   │               │                 │
└─────────────────┘  git restore  └─────────────────┘               └─────────────────┘
```

- **Directorio de trabajo (Working Directory):** los archivos tal como los ves y editas.
- **Staging Area (Área de preparación):** zona intermedia donde preparas lo que irá en el próximo commit. Permite elegir qué cambios incluir.
- **Repositorio (.git/):** el historial completo de commits. Cada commit es una instantánea permanente.

### 2. Los cuatro estados de un archivo

| Estado | Significado | Se ve en `git status` como |
|--------|-------------|---------------------------|
| **Untracked** | Git no lo conoce. Archivo nuevo que nunca se ha añadido. | `Untracked files` (rojo) |
| **Modified** | Git lo conoce, pero has hecho cambios que aún no están en staging. | `Changes not staged for commit` (rojo) |
| **Staged** | Los cambios están en la staging area, listos para el próximo commit. | `Changes to be committed` (verde) |
| **Committed** | Los cambios están guardados en el repositorio. Sin cambios pendientes. | No aparece (directorio limpio) |

### 3. Observa los estados en acción

Asegúrate de estar en tu proyecto:

```bash
cd /workspace/mi-proyecto
```

Crea un archivo nuevo y observa su estado:

```bash
echo "archivo de prueba" > prueba-estados.txt
git status
```

Verás `prueba-estados.txt` como **Untracked** (rojo).

Ahora añádelo al staging:

```bash
git add prueba-estados.txt
git status
```

Ahora aparece como **Staged** (verde): `Changes to be committed`.

Haz el commit:

```bash
git commit -m "Añadir archivo de prueba de estados"
git status
```

Directorio limpio: el archivo está **Committed**.

Modifica el archivo:

```bash
echo "línea adicional" >> prueba-estados.txt
git status
```

Ahora aparece como **Modified** (rojo): `Changes not staged for commit`.

### 4. Limpia el archivo de prueba

```bash
git restore prueba-estados.txt
git rm prueba-estados.txt
git commit -m "Eliminar archivo de prueba"
```

## Resultado esperado

- Has visto los 4 estados de un archivo: untracked → staged → committed → modified.
- Comprendes que `git add` mueve cambios al staging, y `git commit` los guarda permanentemente.

## Checkpoint

✅ Ejecuta `git status` y confirma que el directorio de trabajo está limpio. Puedes identificar en qué área y estado se encuentra un archivo mirando la salida de `git status`.
