# Transición desde sistemas centralizados

## Objetivo

Comprender las diferencias clave al migrar de un sistema centralizado (SVN, TFS/TFVC) a Git, y aplicar recomendaciones para que la transición sea fluida.

## Pasos

### 1. Diferencias de mentalidad

Si vienes de SVN o TFS, estos son los cambios más importantes:

| Aspecto | SVN / TFS (centralizado) | Git (distribuido) |
|---------|-------------------------|-------------------|
| **Dónde está el historial** | Solo en el servidor | En cada clon (copia completa) |
| **Commit** | Envía directamente al servidor | Se guarda localmente. Se sincroniza con `push` |
| **Ramas** | Copias pesadas de carpetas | Punteros ligeros. Crear/borrar una rama es instantáneo |
| **Trabajar sin red** | Imposible (la mayoría de operaciones) | Commit, log, diff, branch: todo funciona offline |
| **Bloqueo de archivos** | Habitual (lock/unlock) | No existe. Los conflictos se resuelven al fusionar |
| **Números de revisión** | Secuenciales (r1, r2, r3...) | Hashes SHA (a3b2c1d...) |
| **Actualizar** | `svn update` | `git pull` (fetch + merge) |

### 2. Cambios de hábito necesarios

#### De "actualizar y trabajar" a "rama y merge"

En SVN, el flujo típico es:

```
svn update → editar → svn commit
```

En Git, el flujo profesional es:

```
git pull → git checkout -b feature/X → editar → git commit → git push → Merge Request
```

**La diferencia clave:** en Git, nunca trabajas directamente sobre la rama principal. Siempre creas una rama.

#### De "bloquear archivos" a "resolver conflictos"

En SVN era común "bloquear" un archivo para que nadie más lo editara. En Git no existe el bloqueo. Si dos personas editan el mismo archivo, Git detecta el conflicto y te pide que lo resuelvas.

Esto asusta al principio, pero los conflictos son normales y la resolución es sencilla (como has practicado en el lab03).

#### De "un commit grande" a "commits pequeños"

En SVN, los commits iban al servidor, así que era habitual acumular cambios y hacer un commit grande al final del día.

En Git, los commits son locales y gratuitos. Haz commits frecuentes y pequeños. Luego sincronizas con `push`.

### 3. Recomendaciones para la migración

1. **Empezar con un flujo simple:** `main` + ramas feature. No implementar GitFlow completo desde el primer día.
2. **Proteger `main` desde el inicio:** nadie debería poder hacer push directo a `main`.
3. **Usar Merge Requests desde el día 1:** aunque sean aprobados por la misma persona, establece el hábito.
4. **Configurar `.gitignore` correctamente:** evita que archivos de IDE, binarios o configuración local lleguen al repositorio.
5. **Formación práctica:** Git se aprende haciendo, no leyendo documentación.

### 4. Mapa de comandos SVN → Git

Si vienes de SVN, esta tabla te ayuda a encontrar el equivalente:

| SVN | Git | Notas |
|-----|-----|-------|
| `svn checkout` | `git clone` | Git descarga todo el historial |
| `svn update` | `git pull` | Equivale a `fetch` + `merge` |
| `svn commit` | `git commit` + `git push` | En Git son dos pasos separados |
| `svn status` | `git status` | Muy similar |
| `svn diff` | `git diff` | Funciona offline en Git |
| `svn log` | `git log` | Funciona offline en Git |
| `svn revert` | `git restore` | Deshace cambios locales |
| `svn copy` (rama) | `git branch` / `git checkout -b` | Instantáneo en Git |
| `svn merge` | `git merge` | Similar, pero Git es más inteligente |

## Resultado esperado

- Comprendes las diferencias fundamentales entre un sistema centralizado y Git.
- Sabes qué hábitos cambiar al migrar a Git.
- Tienes una tabla de equivalencias SVN → Git para consulta rápida.

## Checkpoint

✅ Puedes explicar 3 diferencias clave entre SVN y Git. Conoces el flujo recomendado al migrar a Git (rama + MR en vez de commit directo).
