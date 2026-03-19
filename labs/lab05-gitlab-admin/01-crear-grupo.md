# Crear un grupo en GitLab

## Objetivo

Crear el grupo "equipo-desarrollo" en GitLab y, dentro de él, el proyecto "plataforma-web". Los grupos permiten organizar proyectos relacionados y gestionar permisos de forma centralizada.

## Pasos

### 1. Acceder a GitLab

1. Abre el navegador y accede a **http://localhost:8080**.
2. Inicia sesión con las credenciales: `root` / `Formacion2024!`.

### 2. Crear el grupo

1. Haz clic en **Menu** (icono de hamburguesa) > **Groups** > **Create group**.
2. Completa los campos:
   - **Group name:** `equipo-desarrollo`
   - **Group URL:** `equipo-desarrollo` (se completa automáticamente)
   - **Visibility level:** `Public`
3. Haz clic en **Create group**.

### 3. Crear el proyecto dentro del grupo

1. Dentro del grupo **equipo-desarrollo**, haz clic en **New project**.
2. Selecciona **Create blank project**.
3. Configura el proyecto:
   - **Project name:** `plataforma-web`
   - **Visibility:** `Public`
   - Activa **Initialize repository with a README**.
4. Haz clic en **Create project**.

### 4. Crear un subgrupo

Los subgrupos permiten organizar proyectos dentro de una jerarquía, imitando la estructura de una empresa:

1. Dentro del grupo **equipo-desarrollo**, haz clic en **New subgroup**.
2. Configura:
   - **Subgroup name:** `frontend`
   - **Visibility:** `Public`
3. Haz clic en **Create subgroup**.

Esto crea la estructura: `equipo-desarrollo/frontend`. Puedes crear otro subgrupo `backend` si quieres.

**Ejemplo de organización tipo empresa:**

```
empresa/
├── frontend/
│   ├── webapp
│   └── mobile-app
├── backend/
│   ├── api
│   └── microservicios
└── devops/
    ├── infra
    └── monitoring
```

Los permisos se heredan: un usuario añadido al grupo `empresa` tiene acceso a **todos** los subgrupos y proyectos.

### 5. Niveles de visibilidad

GitLab ofrece tres niveles de visibilidad para grupos y proyectos:

| Nivel | Quién puede ver |
|-------|----------------|
| **Private** | Solo los miembros del grupo/proyecto |
| **Internal** | Cualquier usuario autenticado en la instancia de GitLab |
| **Public** | Cualquiera, incluso sin cuenta |

En entornos corporativos, lo habitual es usar **Private** o **Internal**.

### ¿Para qué sirven los grupos?

Los grupos en GitLab sirven para **organizar proyectos** que comparten contexto o equipo. Además, permiten **gestionar permisos** de forma centralizada: los miembros del grupo heredan roles en todos los proyectos del grupo sin tener que asignarlos uno a uno.

## Comandos listos para copiar

No se requieren comandos en esta actividad; todo se realiza desde la interfaz web de GitLab.

## Resultado esperado

- El grupo **equipo-desarrollo** aparece en la lista de grupos.
- Dentro del grupo existe el subgrupo **frontend**.
- Dentro del grupo existe el proyecto **plataforma-web** con un README inicial.
- La URL del proyecto será: `http://localhost:8080/equipo-desarrollo/plataforma-web`.

## Checkpoint

✅ El grupo **equipo-desarrollo** existe, contiene el subgrupo **frontend** y el proyecto **plataforma-web**.
