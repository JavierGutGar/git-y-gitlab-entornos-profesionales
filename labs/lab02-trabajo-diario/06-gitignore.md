# Uso de .gitignore

## Objetivo

Aprender a excluir archivos del control de versiones usando `.gitignore`, evitando que archivos temporales, de configuración local o dependencias se suban al repositorio.

## Pasos

### 1. Crea archivos que no deberían estar en el repositorio

```bash
cd /workspace/mi-proyecto
echo "DB_PASSWORD=secreto123" > .env
mkdir -p node_modules
echo "paquete falso" > node_modules/paquete.js
echo "debug info" > debug.log
```

### 2. Observa lo que Git detecta

```bash
git status
```

Git muestra `.env`, `node_modules/` y `debug.log` como archivos sin seguimiento (untracked). Estos archivos **nunca** deberían llegar al repositorio.

### 3. Crea el archivo .gitignore

```bash
cat > .gitignore << 'EOF'
# Variables de entorno y secretos
.env
.env.*

# Dependencias
node_modules/

# Logs
*.log

# Sistema operativo
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
EOF
```

### 4. Verifica que Git los ignora

```bash
git status
```

Ahora `.env`, `node_modules/` y `debug.log` **ya no aparecen**. Solo verás `.gitignore` como archivo nuevo.

### 5. Haz commit del .gitignore

```bash
git add .gitignore
git commit -m "Añadir .gitignore con reglas básicas"
```

### 6. Comprueba que funciona

```bash
echo "otro log" > error.log
git status
```

El archivo `error.log` no aparece porque `*.log` está en `.gitignore`.

### 7. Reglas básicas de .gitignore

| Patrón | Qué ignora |
|--------|-----------|
| `archivo.txt` | Un archivo concreto |
| `*.log` | Todos los archivos con extensión `.log` |
| `carpeta/` | Una carpeta completa y su contenido |
| `!importante.log` | Excepción: NO ignorar este archivo aunque coincida con `*.log` |
| `**/temp` | Carpeta `temp` en cualquier nivel de profundidad |

### 8. Limpieza

```bash
rm -rf .env node_modules debug.log error.log
```

## Resultado esperado

- `.gitignore` está en el repositorio y Git ignora los archivos que coinciden con los patrones.
- Archivos sensibles (`.env`), dependencias (`node_modules/`) y temporales (`*.log`) no se rastrean.

## Checkpoint

✅ Ejecuta `git status` y confirma que no aparecen archivos `.env`, `.log` ni la carpeta `node_modules/`. El archivo `.gitignore` está commiteado.
