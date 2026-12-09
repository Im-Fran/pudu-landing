# Preguntas de defensa

Preguntas probables por integrante sobre el Dockerfile y el pipeline, con respuesta corta. Las partes de cada uno vienen del README.

> Las respuestas sobre Dockerfile y nginx describen el estado de `main`. Si la rama de endurecimiento de Docker (HEALTHCHECK, cabeceras, compose endurecido) se fusiona antes de la demo, actualizar estas respuestas.

## Gabriela Gonzalez · web y documentación

1. **¿Dónde está el contenido de la landing y por qué?** En `src/config.js`. Así el texto se cambia en un solo lugar y la demo es un cambio de una línea (`banner.enabled`).
2. **¿Por qué `render.js` está separado de `main.js`?** Son funciones puras que generan HTML; así se prueban con Vitest sin navegador.
3. **¿Cómo evitas que un texto con `<script>` rompa la página?** `escapeHtml` convierte `& < > " '` en entidades antes de insertarlo.
4. **¿Qué muestra el pie de página?** La versión (`APP_VERSION`); si no existe, `git describe`, y si no, `dev`.

## Francisco Solís · repo, CI/CD y seguridad del repositorio

1. **¿Qué protege la rama `main`?** Exige PR, 1 aprobación de otra persona y los checks `lint`, `test`, `audit` y `docker-build`; no permite push directo, ni a administradores.
2. **¿Por qué no se pueden renombrar los jobs del CI?** Esos nombres son los checks requeridos en la protección; si cambian, el PR quedaría esperando checks que ya no existen.
3. **¿Qué hace `require_last_push_approval`?** Quien hizo el último push no puede aprobar su propio PR.
4. **¿Dónde están los secretos?** En GitHub Secrets (`RENDER_DEPLOY_HOOK_URL`) y variables (`PRODUCTION_URL`); nunca en el repo.
5. **¿Por qué el CD se ejecuta al hacer merge y no en el PR?** Porque despliega a producción; solo debe correr con código ya revisado y aprobado.

## Catalina Beas · Docker

1. **¿Por qué dos etapas (multi-stage)?** Node solo se necesita para compilar; la imagen final lleva únicamente nginx y los archivos estáticos, así es más pequeña y con menos superficie de ataque.
2. **¿Por qué se copian primero `package.json` y `package-lock.json`?** Para que la capa de `npm ci` se reutilice como caché cuando las dependencias no cambian.
3. **¿Por qué `nginx-unprivileged` y el puerto 8080?** Corre como usuario no root; un usuario sin privilegios no puede abrir el puerto 80, por eso 8080.
4. **¿Para qué sirve `/healthz`?** Responde `200 ok`; lo usan Render, docker compose y el CD para saber que el servicio está vivo.
5. **¿Por qué el HTML no se cachea y `/assets/` sí?** Los archivos de `assets` llevan hash en el nombre, así que pueden cachearse para siempre; el HTML cambia en cada deploy y no debe quedar en caché.

## Jesus Cornejo · Trivy, caché de Docker, Dependabot y pruebas

1. **¿Qué hace Trivy y por qué no bloquea?** Escanea la imagen en busca de vulnerabilidades altas y críticas; está con `exit-code: "0"` y no es un check requerido, así que solo informa.
2. **¿Cómo acelera el CI la caché de Docker?** Con buildx y `cache-from/cache-to: type=gha` se reutilizan capas entre ejecuciones, por ejemplo la de `npm ci`.
3. **¿Qué hace Dependabot?** Abre PRs semanales para npm, Docker y GitHub Actions; esos PRs pasan por el mismo CI y la misma protección.
4. **¿Qué prueban los tests nuevos?** Que `renderServices` escape el HTML y numere desde `01`, y que el banner de `main` parta desactivado.
5. **¿Por qué la acción de Trivy está fijada por SHA?** Para que una etiqueta movida no cambie el código que se ejecuta.

## Emilio Arrué · demo, plan B y relación con la Eval. 1

1. **¿Qué pasa si el CI falla en plena demo?** Se pasa al plan B: el run exitoso guardado y las capturas de `docs/plan-b.md`.
2. **¿Por qué ensayar en una rama que se cierra sin fusionar?** Porque sin merge no corre el CD ni se despliega; `main` queda con el banner desactivado.
3. **¿Cómo se relaciona esto con la Evaluación 1?** La Eval. 1 diseñó la plataforma del juego en AWS (≈ USD 4.373 al mes); aquí se despliega solo la landing estática con un pipeline a costo $0. Ver `docs/relacion-evaluacion-1.md`.
4. **¿Por qué usar un contenedor si en la Eval. 1 se descartaron?** Allá era el servidor de juego (un binario con estado y UDP); aquí es una web estática sin estado.

## Tomas Rocha · CD, keep-warm y runbook

1. **¿Qué hace el CD paso a paso?** Calcula el SHA corto, construye y publica la imagen en GHCR, llama al deploy hook de Render, espera a ver la versión nueva en producción y entonces crea el tag.
2. **¿Cómo sabe el CD que Render ya desplegó?** Busca el archivo `.js` de la página y comprueba que contenga el SHA de la versión; reintenta hasta 30 veces cada 10 s.
3. **¿Cómo se revierte?** Lo recomendado es `git revert` por PR; en urgencia, rollback en Render o cambiar la imagen al SHA anterior. Ver `docs/despliegue.md`.
4. **¿Para qué el keep-warm?** El plan gratis de Render duerme el servicio a los 15 min; el ping a `/healthz` cada 10 min lo mantiene despierto y se desactiva tras la demo.
5. **¿Por qué `contents: write` en el CD?** Para crear el tag `v1.0.<run_number>` solo después de verificar producción.
