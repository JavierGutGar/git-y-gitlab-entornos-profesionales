# ¿Qué es Git?

## Objetivo

Comprender qué es Git, cómo funciona su modelo distribuido y en qué se diferencia de los sistemas de control de versiones centralizados.

## Pasos

### 1. El problema que resuelve Git

Imagina un equipo de 5 personas editando los mismos archivos. Sin control de versiones, surgen preguntas como: ¿quién cambió qué?, ¿cuál es la versión correcta?, ¿cómo deshago un error?

Git resuelve esto registrando **cada cambio** como una instantánea (snapshot) del proyecto, formando un historial completo y navegable.

### 2. Modelo distribuido vs. centralizado

En un sistema **centralizado** (SVN, TFS, TFVC):

```
  Desarrollador A ──┐
  Desarrollador B ──┼──► Servidor Central (único punto de fallo)
  Desarrollador C ──┘
```

- Existe un único servidor con el historial completo.
- Si el servidor cae, nadie puede trabajar con el historial.
- Cada operación (log, diff, blame) requiere conexión al servidor.

En un sistema **distribuido** (Git):

```
  Desarrollador A ◄──► Repositorio remoto (GitLab, GitHub)
       ▲                      ▲
       │                      │
  Desarrollador B        Desarrollador C
  (clon completo)        (clon completo)
```

- **Cada desarrollador tiene una copia completa** del repositorio y su historial.
- Puedes hacer commits, ver el log, crear ramas y comparar versiones **sin conexión**.
- El repositorio remoto (GitLab) sirve como punto de sincronización, no como dependencia.

### 3. Conceptos clave

| Concepto | Descripción |
|----------|-------------|
| **Repositorio** | Carpeta del proyecto + todo su historial (almacenado en `.git/`) |
| **Commit** | Instantánea del estado completo del proyecto en un momento dado |
| **HEAD** | Puntero que indica en qué commit estás trabajando ahora mismo |
| **Branch (rama)** | Un puntero ligero a un commit. Crear una rama es crear un nuevo puntero, no copiar archivos |
| **Remoto** | Copia del repositorio en un servidor (GitLab). Se sincroniza con `push` y `pull` |

### 4. El historial como grafo (DAG)

Git organiza los commits como un **grafo dirigido acíclico (DAG)**. Cada commit apunta a su commit padre:

```
A ← B ← C ← D  (main)
         ↖
          E ← F  (feature)
```

- `D` es el último commit de `main`. Su padre es `C`.
- `F` es el último commit de `feature`. Su padre es `E`, cuyo padre es `C`.
- Esto permite que Git sepa exactamente cómo divergieron las ramas y cómo fusionarlas.

### 5. Flujo básico: local → remoto

```
Directorio de trabajo → Staging area → Repositorio local → Repositorio remoto
     (editas)            (git add)       (git commit)         (git push)
```

1. **Editas** archivos en tu directorio de trabajo.
2. **Preparas** los cambios con `git add` (staging area).
3. **Confirmas** con `git commit` (se guarda en tu repositorio local).
4. **Sincronizas** con `git push` (envías al remoto: GitLab).

### 6. Diferencias clave frente a SVN/TFS

| Aspecto | SVN / TFS | Git |
|---------|-----------|-----|
| Historial | Solo en el servidor | Completo en cada clon |
| Operaciones offline | No | Sí (commit, log, diff, branch) |
| Ramas | Copias de carpetas (pesadas) | Punteros ligeros (instantáneas) |
| Velocidad | Depende de la red | Operaciones locales, muy rápido |
| Modelo | Centralizado | Distribuido |

### 7. Verifica que Git está instalado

```bash
git --version
```

Deberías ver algo como `git version 2.x.x`.

## Resultado esperado

- Comprendes que Git es un sistema distribuido donde cada clon tiene el historial completo.
- Entiendes los conceptos: repositorio, commit, HEAD, branch como puntero, remoto.
- Sabes que el historial forma un grafo (DAG) y que las ramas son punteros ligeros.

## Checkpoint

✅ Ejecuta `git --version` y confirma que Git está instalado. Puedes explicar con tus palabras la diferencia entre un sistema centralizado y Git.
