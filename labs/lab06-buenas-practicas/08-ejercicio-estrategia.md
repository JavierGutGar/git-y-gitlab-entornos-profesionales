# Ejercicio: define la estrategia Git/GitLab de tu equipo

## Objetivo

Diseñar una estrategia completa de trabajo con Git y GitLab para un equipo, integrando todo lo aprendido en el curso. Este ejercicio simula la tarea real de definir las normas de un equipo que adopta Git.

## Contexto

Imagina que tu equipo de 8 personas va a empezar a usar GitLab. Necesitas definir las reglas del juego antes de empezar. Vamos a documentarlo paso a paso.

## Pasos

### 1. Crea el documento de estrategia

En el proyecto `plataforma-web`:

```bash
cd /workspace/plataforma-web
git checkout develop
git pull origin develop
git checkout -b doc/estrategia-equipo
```

Crea el archivo:

```bash
cat > ESTRATEGIA-GIT.md << 'ENDOFFILE'
# Estrategia Git/GitLab del equipo

## 1. Estructura de ramas

| Rama | Propósito | Quién puede hacer push | Protegida |
|------|-----------|----------------------|-----------|
| `main` | Producción. Código estable y desplegado. | Nadie (solo MR) | Sí |
| `develop` | Integración. Última versión de desarrollo. | Nadie (solo MR) | Sí |
| `feature/*` | Nuevas funcionalidades. | Desarrolladores | No |
| `bugfix/*` | Correcciones de errores. | Desarrolladores | No |
| `hotfix/*` | Correcciones urgentes en producción. | Desarrolladores | No |
| `release/*` | Preparación de una nueva versión. | Maintainers | No |

### Flujo de ramas

```
hotfix/* ─────────────────────── → main
                                     ↑
feature/* → develop → release/* ─────┘
bugfix/*  ↗
```

## 2. Convenciones de commits

Formato: `tipo(scope): descripción en imperativo`

### Tipos permitidos

| Tipo | Uso |
|------|-----|
| `feat` | Nueva funcionalidad |
| `fix` | Corrección de error |
| `docs` | Solo documentación |
| `style` | Formato, sin cambio de lógica |
| `refactor` | Refactorización sin cambio de comportamiento |
| `test` | Añadir o modificar tests |
| `chore` | Tareas de mantenimiento |

### Reglas

- Máximo 50 caracteres en el título
- Modo imperativo: "añadir", no "añadido"
- Referenciar issue cuando sea posible: `feat(auth): añadir login - refs #12`

## 3. Política de Merge Requests

- Todo cambio entra por MR. Sin excepciones.
- Mínimo 1 aprobación antes de fusionar.
- El autor NO puede aprobar su propio MR.
- Usar la plantilla de MR del proyecto.
- Descripción obligatoria con: qué, por qué y referencia al issue.
- Squash commits por defecto para mantener historial limpio.
- Borrar rama fuente tras fusionar.

## 4. Protección mínima de repositorios

### Ramas protegidas

| Rama | Push permitido | Merge permitido |
|------|---------------|----------------|
| `main` | Nadie | Maintainers |
| `develop` | Nadie | Developers + Maintainers |

### Reglas adicionales

- Pipeline CI debe pasar antes de permitir merge (cuando esté configurado).
- No se permite hacer force push a ramas protegidas.
- Las ramas feature se borran automáticamente tras fusionar.

## 5. Roles del equipo

| Rol | Responsabilidades |
|-----|-------------------|
| **Owner** | Configuración del grupo, gestión de miembros |
| **Maintainer** | Fusionar a main, proteger ramas, configurar proyecto |
| **Developer** | Crear ramas, commits, MR, revisiones de código |

## 6. Flujo de trabajo diario

1. `git checkout develop && git pull`
2. `git checkout -b feature/ISSUE-descripcion`
3. Trabajar, hacer commits pequeños y frecuentes
4. `git push -u origin feature/ISSUE-descripcion`
5. Crear MR con plantilla, asignar revisor
6. Atender comentarios de revisión
7. Tras aprobación: merge con squash
8. Rama feature se borra automáticamente
ENDOFFILE
```

### 2. Haz commit y sube el documento

```bash
git add ESTRATEGIA-GIT.md
git commit -m "docs: definir estrategia Git/GitLab del equipo"
git push -u origin doc/estrategia-equipo
```

### 3. Crea un MR para la estrategia

En GitLab:

1. Crea un MR desde `doc/estrategia-equipo` hacia `develop`.
2. Título: "docs: Definir estrategia Git/GitLab del equipo"
3. Descripción: "Documento con las normas de trabajo del equipo: ramas, commits, MR, roles y protecciones."
4. Revisa el contenido.
5. Aprueba y fusiona.

### 4. Reflexiona sobre la estrategia

Revisa el documento y pregúntate:

- ¿Cubre las necesidades de un equipo de 8 personas?
- ¿Es demasiado estricta o demasiado permisiva?
- ¿Qué añadirías o cambiarías para tu equipo real?

### 5. Actualiza develop

```bash
git checkout develop
git pull origin develop
```

### 6. Verifica el documento en GitLab

Abre el proyecto en GitLab y navega a `ESTRATEGIA-GIT.md`. GitLab renderiza el markdown y muestra una versión legible del documento.

## Resultado esperado

- Has definido una estrategia completa: ramas, commits, MR, roles, protecciones y flujo diario.
- El documento está en el repositorio como referencia para todo el equipo.
- Has seguido el propio flujo que defines (rama → commit → MR → merge).

## Checkpoint

✅ El archivo `ESTRATEGIA-GIT.md` está fusionado en `develop` y visible en GitLab. El documento cubre: estructura de ramas, convenciones de commits, política de MR, protecciones y roles.
