# Contexto: ramas en Git

## Objetivo

Comprender qué es realmente una rama en Git, por qué son tan ligeras y verificar que trabajas en el proyecto correcto.

## Pasos

### 1. Navega al proyecto

Asegúrate de estar en el directorio `mi-proyecto` antes de continuar.

```bash
cd /workspace/mi-proyecto
```

### 2. ¿Qué es una rama en Git?

Una rama en Git **no es una copia de archivos**. Es simplemente un **puntero ligero** que apunta a un commit concreto.

```
  A ← B ← C  ← main (puntero)
```

- `main` es un puntero que apunta al commit `C`.
- Cuando haces un nuevo commit, el puntero avanza automáticamente.
- Crear una rama nueva significa crear **otro puntero al mismo commit**. No se copia nada.

```
  A ← B ← C  ← main
              ← feature (nuevo puntero, mismo commit)
```

Esto hace que crear y cambiar de rama sea **instantáneo** en Git, a diferencia de otros sistemas donde crear una rama implica copiar carpetas enteras.

### 3. HEAD: ¿dónde estoy ahora?

`HEAD` es un puntero especial que indica **en qué rama (o commit) estás trabajando**:

```
  HEAD → main → C
```

Cuando cambias de rama con `git checkout feature`, HEAD se mueve:

```
  HEAD → feature → C
```

### 4. Verifica la rama actual

```bash
git branch
```

La rama actual tiene un asterisco `*` delante de su nombre.

### 5. Lista todas las ramas (incluidas remotas)

```bash
git branch -a
```

### 6. Comprende la rama principal

`main` es la rama por defecto en Git. Suele contener el código estable y de producción. El desarrollo se hace en ramas secundarias que luego se integran con `main`.

## Resultado esperado

- Comprendes que una rama es un puntero ligero a un commit, no una copia de archivos.
- Ves la rama `main` listada con un asterisco.
- Estás situado en el directorio `mi-proyecto` sobre la rama `main`.

## Checkpoint

✅ Ejecuta `git branch` y confirma que la rama actual es `main` (aparece con asterisco `* main`). Puedes explicar que una rama es un puntero a un commit.
