# Explorar el historial

## Objetivo

Dominar los comandos para visualizar y explorar el historial de commits de distintas formas, así como comparar cambios entre versiones.

## Pasos

### 1. Ver el log completo

Ejecuta para ver el historial con formato detallado:

```bash
git log
```

Presiona `q` para salir si el log se muestra en un paginador.

### 2. Ver el log compacto (una línea por commit)

```bash
git log --oneline
```

### 3. Ver el log con gráfico de ramas

```bash
git log --oneline --graph
```

### 4. Ver solo los últimos 3 commits

```bash
git log -3
```

O en formato compacto:

```bash
git log --oneline -3
```

### 5. Ver detalles del último commit

```bash
git show HEAD
```

Muestra el mensaje, autor, fecha y el diff del commit más reciente.

### 6. Comparar los dos últimos commits

```bash
git diff HEAD~1 HEAD
```

Muestra las diferencias entre el penúltimo y el último commit.

## Resultado esperado

- `git log`: historial completo con hash, autor, fecha y mensaje
- `git log --oneline`: vista resumida, útil para orientarte
- `git log --graph`: representa ramas visualmente (será lineal si solo tienes main)
- `git show HEAD`: diff del último commit
- `git diff HEAD~1 HEAD`: cambios introducidos en el último commit

## Checkpoint

✅ Verifica que comprendes cada opción:
- `--oneline`: formato corto
- `--graph`: representación gráfica
- `-3`: límite de commits mostrados
- `HEAD`: referencia al commit actual
- `HEAD~1`: referencia al commit anterior
