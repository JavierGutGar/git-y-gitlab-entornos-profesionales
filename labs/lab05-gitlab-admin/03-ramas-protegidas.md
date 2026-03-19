# Ramas protegidas

## Objetivo

Configurar ramas protegidas en el proyecto **plataforma-web** para controlar quién puede fusionar y empujar a **main** y **develop**, y comprobar que las restricciones se aplican correctamente.

## Pasos

### 1. Clonar el proyecto y hacer un cambio

```bash
git clone http://localhost:8080/equipo-desarrollo/plataforma-web.git
cd plataforma-web
```

Añade algún cambio al código (por ejemplo, edita el README) y haz push a `main`:

```bash
echo "# Cambios iniciales" >> README.md
git add README.md
git commit -m "Actualizar README"
git push origin main
```

### 2. Configurar la rama main como protegida

1. En GitLab, ve a **plataforma-web** > **Settings** > **Repository**.
2. Expande **Protected branches**.
3. Localiza la rama **main** (ya está protegida por defecto).
4. Haz clic en **Unprotect** en main y luego vuelve a protegerla con:
   - **Allowed to merge:** `Maintainers`
   - **Allowed to push:** `No one`
5. Guarda los cambios.

### 3. Crear y proteger la rama develop

Crear y subir la rama `develop`:

```bash
git checkout -b develop
git push origin develop
```

En GitLab: **Settings** > **Repository** > **Protected branches**:

1. En **Protect a branch**, selecciona `develop`.
2. **Allowed to merge:** `Developers + Maintainers`
3. **Allowed to push:** `Developers + Maintainers`
4. Haz clic en **Protect**.

### 4. Verificar las restricciones

Prueba a hacer push directo a `main` como desarrollador (debe fallar):

```bash
git checkout main
echo "Cambio no permitido" >> README.md
git add README.md
git commit -m "Intentar push directo a main"
git push origin main
```

Prueba a hacer push a `develop` (debe funcionar):

```bash
git checkout develop
echo "Cambio permitido" >> README.md
git add README.md
git commit -m "Push a develop"
git push origin develop
```

### ¿Por qué proteger ramas?

Las ramas protegidas evitan que se modifique directamente la rama principal y exigen que el trabajo pase por Merge Requests. Con esto se mantiene el historial, se revisa el código y se reduce el riesgo de cambios accidentales en producción.

## Comandos listos para copiar

```bash
git clone http://localhost:8080/equipo-desarrollo/plataforma-web.git
cd plataforma-web
echo "# Cambios iniciales" >> README.md
git add README.md
git commit -m "Actualizar README"
git push origin main
git checkout -b develop
git push origin develop
```

## Resultado esperado

- `git push origin main` falla con un mensaje indicando que la rama está protegida.
- `git push origin develop` se completa correctamente.
- En **Settings** > **Repository** > **Protected branches**, `main` solo permite merge a Maintainers y push a nadie; `develop` permite merge y push a Developers y Maintainers.

## Checkpoint

✅ El push directo a **main** es rechazado; el push a **develop** funciona correctamente.
