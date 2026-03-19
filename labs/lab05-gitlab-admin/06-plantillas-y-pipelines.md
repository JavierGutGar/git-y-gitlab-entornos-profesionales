# Plantillas y mención de CI/CD

## Objetivo

Configurar plantillas de descripción para Issues y Merge Requests, y entender cómo se integra la automatización CI/CD en la configuración del proyecto.

## Pasos

### 1. Crear plantilla de Merge Request

Las plantillas aseguran que todos los MR del equipo sigan el mismo formato.

En la terminal, dentro del proyecto `plataforma-web`:

```bash
cd /workspace/plataforma-web
git checkout develop
git pull origin develop
mkdir -p .gitlab/merge_request_templates
```

Crea el archivo de plantilla:

```bash
cat > .gitlab/merge_request_templates/default.md << 'EOF'
## Descripción

<!-- Explica brevemente qué hace este MR y por qué -->

## Cambios realizados

- 

## Issue relacionado

Closes #

## Tipo de cambio

- [ ] Nueva funcionalidad (feature)
- [ ] Corrección de error (bugfix)
- [ ] Refactorización
- [ ] Documentación
- [ ] Otros

## Checklist

- [ ] He revisado mi propio código
- [ ] He probado los cambios
- [ ] La documentación está actualizada
EOF
```

### 2. Crear plantilla de Issue

```bash
mkdir -p .gitlab/issue_templates
```

```bash
cat > .gitlab/issue_templates/feature.md << 'EOF'
## Descripción

<!-- ¿Qué funcionalidad se necesita? -->

## Criterios de aceptación

- [ ] 

## Prioridad

- [ ] Alta
- [ ] Media
- [ ] Baja

## Información adicional

<!-- Capturas, diagramas, referencias -->
EOF
```

### 3. Sube las plantillas al repositorio

```bash
git add .gitlab/
git commit -m "chore: añadir plantillas de MR e issues"
git push origin develop
```

### 4. Verifica las plantillas

1. En GitLab, ve al proyecto **plataforma-web**.
2. Crea un nuevo Issue: verás un desplegable **Choose a template** con la opción `feature`.
3. Crea un nuevo MR: el campo descripción se pre-rellena con la plantilla `default`.

### 5. Integración con CI/CD (visión general)

Aunque la configuración de pipelines CI/CD no es parte de este curso, es importante saber cómo encaja con la administración del proyecto:

**Dónde se configura:**
- Los pipelines se definen en un archivo `.gitlab-ci.yml` en la raíz del repositorio.
- En **Settings → CI/CD** puedes configurar variables, runners y reglas.

**Cómo se relaciona con lo que hemos visto:**

| Funcionalidad | Relación con CI/CD |
|---------------|-------------------|
| Ramas protegidas | Puedes exigir que el pipeline pase antes de permitir el merge |
| Merge Requests | Muestran el estado del pipeline (✅ passed / ❌ failed) |
| Aprobaciones | Se pueden combinar con pipelines: aprobar Y pasar tests |
| Merge automático | "Merge when pipeline succeeds" fusiona cuando todo está verde |

**Ejemplo conceptual** de un `.gitlab-ci.yml` básico:

```yaml
stages:
  - test
  - build

tests:
  stage: test
  script:
    - echo "Ejecutando tests..."

build:
  stage: build
  script:
    - echo "Construyendo la aplicación..."
```

> Este archivo no lo vamos a crear en el proyecto. Es solo para que entiendas cómo encaja en el flujo.

## Resultado esperado

- Las plantillas están disponibles en GitLab al crear Issues y MRs.
- Comprendes dónde encaja CI/CD en la configuración del proyecto.

## Checkpoint

✅ Al crear un nuevo MR en GitLab, la descripción se pre-rellena con la plantilla. Puedes explicar cómo los pipelines se relacionan con MR y ramas protegidas.
