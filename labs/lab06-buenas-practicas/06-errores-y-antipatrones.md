# Errores comunes y antipatrones

## Objetivo

Identificar los errores más frecuentes al empezar con Git y los antipatrones que degradan la calidad del trabajo en equipo, para evitarlos desde el principio.

## Pasos

### 1. Errores comunes al empezar con Git

Lee cada error y ejecuta los comandos para entender cómo evitarlos.

#### Error 1: Hacer commit directamente en main

```bash
cd /workspace/plataforma-web
git checkout develop
```

**El error:** trabajar directamente en `main` o `develop` sin crear una rama feature. Esto causa problemas cuando hay que revertir cambios o trabajar en paralelo.

**La solución:** siempre crea una rama antes de empezar a trabajar:

```bash
git checkout -b feature/mi-cambio
```

#### Error 2: Commits enormes con muchos cambios

**El error:** hacer un solo commit con 20 archivos modificados y mensaje "Cambios varios".

**La solución:** commits pequeños y atómicos. Cada commit debe representar **un único cambio lógico**:

```bash
git add archivo-especifico.html
git commit -m "feat(pagina): añadir sección de contacto"
```

#### Error 3: No revisar antes de hacer commit

**El error:** hacer `git add .` y `git commit` sin revisar qué se está incluyendo.

**La solución:** siempre revisa antes:

```bash
git status
git diff
git diff --staged
```

#### Error 4: Usar `git push --force` sin cuidado

**El error:** forzar un push que sobreescribe el historial remoto, perdiendo el trabajo de otros.

**La regla:** nunca uses `--force` en ramas compartidas (`main`, `develop`). Si necesitas forzar en tu rama feature, usa `--force-with-lease` que es más seguro:

```bash
git push --force-with-lease origin mi-rama
```

#### Error 5: No hacer pull antes de empezar a trabajar

**El error:** empezar a trabajar en una rama desactualizada.

**La solución:**

```bash
git checkout develop
git pull origin develop
git checkout -b feature/nueva-tarea
```

### 2. Antipatrones frecuentes

| Antipatón | Problema | Solución |
|-----------|----------|----------|
| **Ramas eternas** | Rama feature abierta semanas o meses. Acumula conflictos. | Ramas cortas (1-3 días). Integra frecuentemente. |
| **Commit "WIP" permanente** | Commits con mensaje "WIP", "cambios", "fix" que nunca se limpian. | Usa squash en el MR o reescribe mensajes antes de pedir revisión. |
| **Rebase en ramas compartidas** | Hacer rebase de `main` o `develop` reescribe el historial público. | Solo haz rebase en tus ramas locales/personales. |
| **Ignorar el .gitignore** | Subir `.env`, `node_modules/`, binarios al repositorio. | Configura `.gitignore` desde el primer commit. |
| **MR gigantes** | MR con 50+ archivos que nadie puede revisar. | Divide en MRs pequeños y enfocados (máx. ~400 líneas). |
| **No usar Issues** | Trabajar sin contexto ni trazabilidad. | Cada cambio empieza con un Issue. La rama referencia el Issue. |
| **Copiar/pegar entre ramas** | Copiar cambios manualmente en vez de hacer merge/cherry-pick. | Usa las herramientas de Git: merge, rebase, cherry-pick. |

### 3. Comprueba tu proyecto actual

Revisa si tu proyecto actual tiene alguno de estos problemas:

```bash
git log --oneline -20
```

Pregúntate:
- ¿Los mensajes de commit son descriptivos?
- ¿Hay commits "WIP" o "fix" sin contexto?
- ¿Las ramas se han fusionado y limpiado?

```bash
git branch -a
```

- ¿Hay ramas que deberían haberse borrado?

## Resultado esperado

- Reconoces los 5 errores comunes y sabes cómo evitarlos.
- Identificas los antipatrones y puedes detectarlos en tu trabajo diario.

## Checkpoint

✅ Has revisado el historial de tu proyecto y las ramas. Puedes nombrar al menos 3 errores comunes y 3 antipatrones, y explicar cómo evitarlos.
