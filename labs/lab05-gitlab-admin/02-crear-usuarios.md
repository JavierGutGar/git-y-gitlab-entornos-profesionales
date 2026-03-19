# Crear usuarios y asignar roles

## Objetivo

Crear dos usuarios desarrolladores, añadirlos al grupo **equipo-desarrollo** con rol **Developer** y entender el sistema de roles de GitLab.

## Pasos

### 1. Acceder al área de administración

1. Haz clic en el icono de **llave inglesa** (Admin Area).
2. Ve a **Users** > **New user**.

### 2. Crear el usuario desarrollador1

1. Completa los campos:
   - **Name:** `Ana García`
   - **Username:** `desarrollador1`
   - **Email:** `dev1@formacion.local`
   - **Password:** `Dev1Pass2024!`
   - **Confirm password:** `Dev1Pass2024!`
2. Haz clic en **Create user**.

### 3. Crear el usuario desarrollador2

1. Ve a **Users** > **New user**.
2. Completa los campos:
   - **Name:** `Carlos López`
   - **Username:** `desarrollador2`
   - **Email:** `dev2@formacion.local`
   - **Password:** `Dev2Pass2024!`
   - **Confirm password:** `Dev2Pass2024!`
3. Haz clic en **Create user**.

### 4. Añadir miembros al grupo

1. Ve a **Menu** > **Groups** > **equipo-desarrollo**.
2. En el menú lateral, haz clic en **Members**.
3. Haz clic en **Invite members**.
4. Invita a **desarrollador1** con rol **Developer** y haz clic en **Invite**.
5. Invita a **desarrollador2** con rol **Developer** y haz clic en **Invite**.

### Roles en GitLab

| Rol         | Descripción breve                                                                 |
|------------|------------------------------------------------------------------------------------|
| Guest      | Acceso muy limitado: puede ver proyectos y dejar comentarios.                     |
| Reporter   | Puede ver, clonar y crear issues, pero no modificar código.                        |
| Developer  | Puede empujar ramas, crear MRs y trabajar en el código.                            |
| Maintainer | Puede fusionar MRs, proteger ramas y configurar el proyecto.                       |
| Owner      | Control total: gestión de miembros, eliminación y configuración avanzada del grupo.|

## Comandos listos para copiar

No se requieren comandos en esta actividad; todo se realiza desde la interfaz web de GitLab.

## Resultado esperado

- Los usuarios **desarrollador1** y **desarrollador2** existen en GitLab.
- La página de miembros del grupo **equipo-desarrollo** muestra 3 miembros:
  - **root** (Owner)
  - **desarrollador1** (Developer)
  - **desarrollador2** (Developer)

## Checkpoint

✅ La página de miembros del grupo muestra 3 miembros: root como Owner y ambos desarrolladores como Developer.
