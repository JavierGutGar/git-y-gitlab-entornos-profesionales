# Abrir GitHub Codespaces

## Objetivo

Hacer un fork del repositorio y abrir el entorno de desarrollo en GitHub Codespaces. Codespaces es un entorno de desarrollo en la nube que te permite codificar directamente en el navegador sin instalar nada en tu máquina.

## Pasos

### 1. Haz fork del repositorio

1. Abre el repositorio original en GitHub.
2. Haz clic en el botón **Fork** (esquina superior derecha).
3. Selecciona tu cuenta o organización donde quieres el fork.
4. Espera a que GitHub cree la copia del repositorio en tu cuenta.

*Descripción de captura:* Verás un botón verde "Fork" junto a "Star" y "Watch".

### 2. Abre el Codespace

1. Una vez en tu fork, haz clic en el botón verde **Code**.
2. Selecciona la pestaña **Codespaces**.
3. Haz clic en **Create codespace on main** (o en la rama que uses).

*Descripción de captura:* Menú desplegable con opciones "Local", "SSH" y "Codespaces". En Codespaces aparece el botón para crear el codespace.

### 3. Espera a que se inicialice

1. Codespaces creará un contenedor con VS Code en el navegador.
2. Espera a que la máquina se aprovisione (suele tardar 1-2 minutos).
3. Se abrirá automáticamente el editor en tu navegador.

*Descripción de captura:* Pantalla de carga de GitHub Codespaces con barra de progreso y mensaje "Setting up your codespace".

### 4. Verifica que la terminal funciona

1. Abre la terminal integrada: menú **Terminal** → **New Terminal**, o usa el atajo `` Ctrl+` `` (Ctrl+acento grave).
2. Ejecuta un comando sencillo:

```bash
echo "Hola, Codespace"
```

3. Debes ver la salida en la terminal.

## Resultado esperado

- Tu fork del repositorio visible en tu cuenta de GitHub.
- Un Codespace activo con VS Code abierto en el navegador.
- La terminal responde correctamente mostrando `Hola, Codespace`.

## Checkpoint

✅ La terminal abre sin errores y ejecuta comandos correctamente. Puedes ver el prompt listo para escribir y los comandos devuelven salida.
