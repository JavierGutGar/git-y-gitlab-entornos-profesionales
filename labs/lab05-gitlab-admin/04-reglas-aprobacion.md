# Reglas de aprobación en Merge Requests

## Objetivo

Configurar una regla de aprobación en el proyecto **plataforma-web**, crear un Merge Request y fusionarlo tras obtener la aprobación requerida.

## Pasos

### 1. Configurar las aprobaciones requeridas

1. En GitLab, ve a **plataforma-web** > **Settings** > **Merge Requests**.
2. En **Merge request approvals**, localiza **Approvals required**.
3. Establece el valor en `1`.
4. Haz clic en **Save changes**.

### 2. Crear la rama y el cambio

```bash
git checkout develop
git pull origin develop
git checkout -b feature/nueva-pagina
```

Realiza un cambio (por ejemplo, crea un archivo nuevo):

```bash
echo "# Nueva página" > nueva-pagina.md
git add nueva-pagina.md
git commit -m "Añadir nueva página"
git push origin feature/nueva-pagina
```

### 3. Crear el Merge Request

1. En GitLab, verás el banner **Create merge request** para la rama recién subida.
2. Haz clic en **Create merge request**.
3. Asegúrate de que la rama origen es `feature/nueva-pagina` y la destino es `develop`.
4. Añade un título descriptivo (ej. "Añadir nueva página") y una descripción si lo deseas.
5. Haz clic en **Create merge request**.

### 4. Comprobar el requisito de aprobación

En el MR verás el indicador **Requires 1 approval** (o similar) en amarillo o rojo hasta que se cumpla.

### 5. Aprobar y fusionar

1. Inicia sesión como **root** (Maintainer).
2. En el MR, haz clic en **Approve**.
3. Tras la aprobación, el botón **Merge** se habilita.
4. Haz clic en **Merge**.

### ¿Por qué usar reglas de aprobación?

Las reglas de aprobación garantizan que otro miembro del equipo revise el código antes de fusionar, mejorando la calidad y reduciendo errores. En equipos grandes, permiten distribuir la responsabilidad de revisión y mantener un flujo de trabajo más seguro.

## Comandos listos para copiar

```bash
git checkout develop
git pull origin develop
git checkout -b feature/nueva-pagina
echo "# Nueva página" > nueva-pagina.md
git add nueva-pagina.md
git commit -m "Añadir nueva página"
git push origin feature/nueva-pagina
```

## Resultado esperado

- El MR muestra "Requires 1 approval" hasta que se aprueba.
- Tras aprobar como root, el botón **Merge** está habilitado.
- Tras fusionar, el MR queda en estado **Merged** y los cambios están en la rama `develop`.

## Checkpoint

✅ El Merge Request se fusionó correctamente después de obtener la aprobación requerida.
