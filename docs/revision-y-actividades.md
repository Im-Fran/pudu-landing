# Revisión del landing y reparto de actividades (Evaluación 2)

Revisión hecha el 7-dic-2026 sobre `main` (`19ff6aa`). Plazo de enlaces: **miércoles 9-dic 23:59**. Demo: **jueves 10-dic**.

## 1. Estado real frente a la pauta

| Criterio | Estado | Evidencia / qué falta |
|---|---|---|
| Landing (req. 1) | Cumple | Nombre, propuesta de valor, servicios, contacto, versión en el pie y banner editable en `src/config.js`. |
| C1 Repo y ramas (10) | Parcial | `main` aparece protegida y hay PR #1 con aprobación de `cbeas-bit`. Faltan: README completo (3 secciones `PENDIENTE`) y **commits de todos**: los 5 commits de `main` son de un solo autor. |
| C2 Docker (15) | Cumple | Multi-stage, `nginx-unprivileged` (no root), `.dockerignore`, un comando (`docker compose up --build`). Mejorable (sección 3). |
| C3 CI (20) | Cumple en `main` | 4 jobs (`lint`, `test`, `audit`, `docker-build`) en verde en PR #1. Trivy opcional no está. |
| C4 CD (20) | Cumple | El CD corrió con éxito en `main` (build, push a GHCR, deploy hook de Render, verificación por versión). Sin secretos en el repo. |
| C5 Demo (15) | Sin preparar | No hay guion, ensayo ni plan B. |
| C6 Coherencia Eval. 1 (5) | Sin preparar | README dice `PENDIENTE`. |
| C7 Defensa individual (15) | En riesgo | Solo 2 personas distintas de quien armó todo aparecen en el historial (PR #1 y PR #2). |

Verificado localmente: `npm ci`, `npm run lint` (0 warnings), `npm test` (6/6), `npm run build` y `npm audit --audit-level=high` (0 vulnerabilidades) pasan. No pude levantar Docker aquí (no hay daemon); el build de Docker se validó por el CI del PR #1.

## 2. Hallazgos de la revisión

### Bloqueantes o urgentes

1. **PR #2 (`feature/ci`, de Ghostblack148) es incompatible con `main`.** Agrega `.github/workflows/ci.yml`, que ya existe en `main` (conflicto). Además renombra los jobs a `quality`, `docker` y `trivy`, pero la protección de `main` exige los checks `lint`, `test`, `audit` y `docker-build`. Si se mezcla tal cual, esos checks nunca se reportan y **ningún PR podría fusionarse**. También usa `actions/*@v4` mientras `main` usa `@v7`. Hay que rehacerlo sobre `main` (actividad de Persona 4).
2. **README con tres `PENDIENTE`:** URL de producción, plan B y relación con la Evaluación 1. Son parte de C1, C5 y C6.
3. **Historial desbalanceado.** Es lo que motiva este reparto: C1 pide "commits de todos" y C7 evalúa a cada uno por su aporte.
4. **Cada merge a `main` dispara un despliegue.** Con `enforce_admins` y `require_last_push_approval`, quien hace el último push no puede aprobar su propio PR. Planificar las revisiones cruzadas (sección 4).

### Mejoras de la landing (Persona 1, pendiente tuyo)

- Todo el contenido se pinta con JavaScript desde `config.js`; el HTML base tiene contenedores vacíos. Sin JS la página queda en blanco y los buscadores no ven el texto. Mínimo: `<noscript>`; ideal: prerender en el build.
- El correo `contacto@pudugames.example` y el `TODO (grupo)` en `src/config.js` son datos de relleno. Para una "landing en producción" conviene un contacto real.
- `index.html` tiene textos fuera de `config.js`: el eyebrow "Nuevo · Juego por equipos", las 3 estadísticas ("5v5", "10 min", "< 80 ms") y el título. Rompe la regla de "todo el texto sale de config".
- Faltan metadatos para compartir (`og:title`, `og:description`, `og:image`) y `theme-color`.
- `style.css`: no hay `prefers-reduced-motion` ni estado `:focus-visible` visible en enlaces y botones.

### Mejoras de Docker y nginx (Persona 3)

- Imágenes base sin versión fija (`node:22-alpine`, `nginx-unprivileged:stable-alpine`). Fijar el tag mejora la reproducibilidad.
- El `HEALTHCHECK` está solo en `docker-compose.yml`; con `docker run` no existe.
- `nginx.conf` no define cabeceras de seguridad (`X-Content-Type-Options`, `Referrer-Policy`, `Content-Security-Policy`) ni gzip.
- Cuidado: en nginx, un `add_header` dentro de un `location` **reemplaza** a los del nivel `server`. Hay que repetirlos o usar un `include`.

### Mejoras de CI (Persona 4)

- No hay escaneo Trivy (opcional en la pauta) ni Dependabot.
- Las pruebas (6) son válidas pero superficiales: no prueban `renderServices`, el escape de HTML ni la forma de `config.js`.
- No hay caché de capas Docker en CI; sirve para mantenerse bajo 5 min.

### Mejoras de CD (Persona 5)

- El plan gratuito de Render se duerme a los 15 min sin tráfico; el primer acceso en la demo puede tardar.
- No hay resumen del despliegue (URL y versión) ni etiqueta/tag de versión; la pauta acepta "tag o commit", y un tag ayuda en la demo.
- Falta un runbook: cómo ver logs, cómo revertir (redesplegar el SHA anterior) y dónde están los secretos.

## 3. Reglas del reparto (para evitar conflictos y problemas de CI)

- **Archivos separados por persona.** Solo Persona 2 edita `README.md`. Quien necesite algo en el README se lo pide por el PR o el chat.
- **Una rama `feature/<tema>` y un PR por persona** hacia `main`, con al menos **2 commits propios** (autor = esa persona, con su correo asociado a GitHub; revisar `git config user.email`).
- **Mensajes de commit** en el estilo del repo: `tipo: descripción en español` (`docs:`, `ci:`, `build:`, `test:`, `chore:`).
- **Nadie cambia los nombres de los jobs** `lint`, `test`, `audit`, `docker-build`.
- **Banner:** en `main` debe quedar `banner.enabled: false` al congelar. La demo consiste en activarlo.
- **Usar la plantilla de PR** (`.github/pull_request_template.md`) y esperar CI en verde antes de pedir revisión.
- **Fusionar de a uno** (cada merge despliega y las ejecuciones del CD se encolan).

## 4. Actividades por persona

> El reparto de nombres está pendiente de que lo confirmen: según el historial, Ghostblack148 abrió el PR de CI (Persona 4) y cbeas-bit revisó el PR #1. Tú (Persona 1/2 más lo que ya hiciste de 3, 4 y 5) quedas como revisor final y administrador.

### Persona 2 · Repositorio, ramas y README (C1)

Rama: `feature/readme-contribucion`. Archivos: `README.md`, `CONTRIBUTING.md`, `.github/CODEOWNERS`, `.github/ISSUE_TEMPLATE/`.

1. `docs: completa el README con la URL de producción y los integrantes` — URL real (ver `PRODUCTION_URL` en GitHub), tabla de integrantes con su usuario de GitHub y persona asignada, badge del workflow de CI.
2. `docs: agrega guía de contribución y flujo de ramas` — `CONTRIBUTING.md`: ramas `feature/*`, convención de commits, regla de 1 aprobación, cómo abrir un PR.
3. `chore: agrega CODEOWNERS y plantilla de issues` — `.github/CODEOWNERS` y una plantilla de issue (bug / mejora).
4. Verificar y anotar en el README que el profe tiene acceso (el repo es público; confirmar de todos modos en Settings → Collaborators si el curso lo pide).
5. Cuando Persona 6 entregue sus archivos, enlazarlos desde el README (`docs/guion-demo.md`, `docs/plan-b.md`, `docs/relacion-evaluacion-1.md`) y reemplazar los `PENDIENTE`.

Revisa: Persona 3.

### Persona 3 · Docker (C2)

Rama: `feature/docker-endurecimiento`. Archivos: `Dockerfile`, `nginx.conf`, `docker-compose.yml`, `.dockerignore`.

1. `build: fija versiones de las imágenes base y agrega HEALTHCHECK` — tags concretos (por ejemplo `node:22.x-alpine`) y `HEALTHCHECK` contra `/healthz` en el Dockerfile.
2. `build: agrega etiquetas OCI a la imagen` — `ARG`/`LABEL` `org.opencontainers.image.source`, `.revision` (usar `APP_VERSION`).
3. `feat: agrega cabeceras de seguridad y gzip en nginx` — `X-Content-Type-Options: nosniff`, `Referrer-Policy`, `Content-Security-Policy: default-src 'self'; img-src 'self' data:` y `gzip on`. Recordar la regla de `add_header` por `location` (sección 2) y probar con `curl -I`.
4. `build: endurece docker compose` — `read_only: true` con `tmpfs` para `/tmp`, `cap_drop: [ALL]`, `security_opt: [no-new-privileges:true]`. Comprobar que sigue levantando con `docker compose up --build`.
5. Medir el tamaño final (`docker images`) y dejarlo en la descripción del PR para que Persona 2 lo anote en el README.

Prueba local obligatoria: `docker compose up --build`, abrir `http://localhost:8080`, `curl -f localhost:8080/healthz`, `docker exec <contenedor> id -u` distinto de 0. Revisa: Persona 4.

### Persona 4 · Integración continua (C3)

Rama: `feature/ci-trivy-dependabot` (reemplaza a `feature/ci`; **cerrar el PR #2** con un comentario que explique el motivo, o rebasarlo). Archivos: `.github/workflows/ci.yml`, `.github/dependabot.yml`, `tests/`.

1. `ci: agrega escaneo Trivy de la imagen` — job nuevo `trivy` (no requerido), `needs: docker-build` o con su propio build, `exit-code: "0"` (solo informa). **No renombrar** los 4 jobs existentes.
2. `ci: cachea las capas de Docker` — `docker/setup-buildx-action` + `docker/build-push-action` con `cache-from/to: type=gha`; conservar el `--build-arg` y la prueba de humo. Dejar el tiempo total del workflow en la descripción del PR (meta: menos de 5 min).
3. `chore: agrega Dependabot para npm, Docker y Actions` — `.github/dependabot.yml`, revisión semanal.
4. `test: agrega pruebas de renderizado y de configuración` — archivos nuevos `tests/render.test.js` (escape de HTML en `renderServices`, numeración `01, 02…`) y `tests/config.test.js` (cada feature/servicio tiene `title` y `text`; el banner tiene `enabled` y `text`). Archivos nuevos: no choca con nadie.
5. Probar un PR con un check en rojo (por ejemplo, una prueba rota en una rama de ensayo) y guardar la captura de que el botón de merge queda bloqueado; es evidencia para C3 y para el plan B.

Revisa: Persona 5.

### Persona 5 · Despliegue continuo (C4)

Rama: `feature/cd-resumen-y-runbook`. Archivos: `.github/workflows/cd.yml`, `.github/workflows/keep-warm.yml`, `docs/despliegue.md`.

1. `ci: agrega resumen del despliegue en el CD` — escribir en `$GITHUB_STEP_SUMMARY` la URL, la versión y la imagen publicada.
2. `ci: agrega workflow_dispatch al CD` — permite re-ejecutar el despliegue a mano sin un commit nuevo.
3. `ci: crea un tag de versión al desplegar` — `permissions: contents: write` y `git tag`/release `v1.0.<run_number>` solo tras la verificación exitosa (así el pie puede mostrar un tag real a futuro).
4. `ci: agrega keep-warm para el plan gratuito de Render` — `keep-warm.yml` con `schedule` (cada 10 min) que hace `curl -f $PRODUCTION_URL/healthz`; comentar que se desactiva después de la demo.
5. `docs: agrega runbook de despliegue` — `docs/despliegue.md`: dónde están los secretos (solo GitHub Secrets), cómo ver logs en Render, cómo revertir (redesplegar el SHA anterior) y confirmar que el costo es $0.

Advertencia: los cambios a `cd.yml` solo se ejecutan al fusionar a `main`; el CD de ese merge es la prueba. Revisión extra de Persona 1 antes del merge. Revisa: Persona 6.

### Persona 6 · Demostración y coherencia con la Evaluación 1 (C5 + C6)

Rama: `feature/guion-demo`. Solo archivos nuevos en `docs/`.

1. `docs: agrega el guion de la demostración de 10 minutos` — `docs/guion-demo.md` con la tabla minuto a minuto de la pauta (contexto 1 · repo 1,5 · cambio y PR 1,5 · CI en vivo 2 · aprobación y merge 1 · deploy 2 · cierre 1), quién habla en cada bloque y qué pestañas tener abiertas.
2. `docs: agrega el plan B de la demostración` — `docs/plan-b.md` con enlaces a una ejecución exitosa del CI y del CD (el CD de `main` ya tiene una exitosa: run 47727387207) y capturas.
3. `docs: explica la relación con la evaluación 1` — `docs/relacion-evaluacion-1.md`: tabla "arquitectura de la Eval. 1 vs. lo desplegado" (por ejemplo AWS con autoescalado vs. Render + GHCR), y justificación de las diferencias en costo, tiempo y alcance. Persona 2 lo enlaza en el README.
4. `docs: agrega preguntas de defensa por integrante` — `docs/preguntas-defensa.md`: 3 a 5 preguntas probables por persona sobre el Dockerfile y el pipeline (C7), con respuesta corta.
5. Coordinar un **ensayo completo antes del miércoles 9 a las 12:00**, usando una rama `ensayo/banner` y **cerrando el PR sin fusionar**. Si se fusiona un ensayo con `banner.enabled: true`, la demo del jueves no tendría cambio que mostrar.

Revisa: Persona 2.

## 5. Calendario propuesto

| Cuándo | Qué |
|---|---|
| Lun 7-dic (hoy) | Cada persona crea su rama y hace sus commits. Persona 4 cierra o rehace el PR #2. |
| Mar 8-dic | PRs abiertos, CI en verde, revisión cruzada (P2←P3, P3←P4, P4←P5, P5←P6, P6←P2). Tú apruebas lo que falte y vas fusionando de a uno. |
| Mié 9-dic hasta 12:00 | Todo fusionado; ensayo completo de la demo. |
| Mié 9-dic tarde | Tú: verificar producción (URL, versión en el pie, `/healthz`), pegar la URL en el README y entregar enlaces en la plataforma. **Congelar `main` antes de las 23:59.** |
| Jue 10-dic | Demo: 10 min + 5 de preguntas; todos exponen. |

## 6. Checklist de cierre (antes de las 23:59 del miércoles)

- [ ] `README.md` sin ningún `PENDIENTE`
- [ ] Cada integrante tiene al menos un PR o commits propios en el historial
- [ ] `main` protegida (checks `lint`, `test`, `audit`, `docker-build`; 1 aprobación)
- [ ] PR #2 cerrado o rehecho sobre `main`
- [ ] Último CD en verde y producción muestra la versión del último merge
- [ ] `banner.enabled: false` en `main`
- [ ] Enlaces (repo + URL de producción) entregados en la plataforma
