# Acceder a GitLab en el navegador

## Objetivo

Abrir GitLab en el navegador desde el Codespace, iniciar sesión con las credenciales por defecto y explorar la interfaz.

## Pasos

### 1. Abre la pestaña Ports

1. En VS Code (dentro del Codespace), abre el panel **Ports** (puertos).
2. Si no lo ves, usa el menú **View** → **Ports** o haz clic en el icono de puertos en la barra lateral inferior.

### 2. Localiza el puerto 8080

1. Busca en la lista el puerto **8080** (donde corre GitLab).
2. Verifica que su visibilidad sea **Public** si quieres acceder desde fuera.
3. Haz clic en el icono del **globo** junto al puerto 8080 para abrirlo en el navegador.

### 3. Inicia sesión en GitLab

1. En la página que se abre, introduce las credenciales:
   - **Usuario:** `root`
   - **Contraseña:** `Formacion2024!`
2. Haz clic en **Sign in**.

### 4. Navega por la interfaz de GitLab

Una vez dentro, explora:

- **Dashboard:** página principal con proyectos recientes.
- **Projects:** lista de proyectos.
- **Groups:** grupos de la organización.
- Menú de usuario (icono en la esquina superior derecha).

## Resultado esperado

- Se abre GitLab en el navegador en el puerto 8080.
- La sesión se inicia correctamente con `root` / `Formacion2024!`.
- Ves el dashboard de GitLab con menús de navegación y la interfaz principal.

## Checkpoint

✅ Puedes ver el dashboard de GitLab tras iniciar sesión. La interfaz carga correctamente y no aparecen errores 502 o "unreachable".
