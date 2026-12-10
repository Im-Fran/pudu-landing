# Pudú Games · Landing

[![CI](https://github.com/Im-Fran/pudu-landing/actions/workflows/ci.yml/badge.svg?event=pull_request)](https://github.com/Im-Fran/pudu-landing/actions/workflows/ci.yml)
[![CD](https://github.com/Im-Fran/pudu-landing/actions/workflows/cd.yml/badge.svg?branch=main)](https://github.com/Im-Fran/pudu-landing/actions/workflows/cd.yml)

Landing de **Pudú Games** (producto: *Pudú Arena*) para INFO8002 · Computación en la Nube (UTEM), Evaluación 2 "De la arquitectura a producción".

- **Repositorio:** https://github.com/Im-Fran/pudu-landing
- **Producción:** https://pudu-landing.onrender.com (HTTPS, desplegada en Render; chequeo de salud en `/healthz`)
- **Cómo colaborar:** ver [CONTRIBUTING.md](CONTRIBUTING.md)

## Integrantes

| Integrante | Usuario de GitHub | Parte |
|---|---|---|
| Gabriela Gonzalez | [@Gabyby20](https://github.com/Gabyby20) | Desarrollo inicial de la web y actualización de archivos y documentación. |
| Francisco Solís | [@Im-Fran](https://github.com/Im-Fran) | Creación del repositorio, subida del zip con la web generada por Gabriela Gonzalez, CI/CD y configuración de seguridad del repositorio. |
| Catalina Beas | [@cbeas-bit](https://github.com/cbeas-bit) | Docker: fijar versiones de imágenes, `HEALTHCHECK`, cabeceras de seguridad y gzip en nginx, endurecer compose. |
| Jesus Cornejo | [@Ghostblack148](https://github.com/Ghostblack148) | Escaneo con Trivy, caché de Docker, Dependabot y pruebas nuevas. |
| Emilio Arrué | [@milo4rruec](https://github.com/milo4rruec) | Guion de 10 min, plan B, relación con la Evaluación 1 y preguntas de defensa. |
| Tomas Rocha | [@Trocha1290](https://github.com/Trocha1290) | Resumen del deploy, tag de versión, keep-warm para Render y runbook. Rama: `feature/cd-resumen-y-runbook`. |

## Cómo ejecutarla

```bash
docker compose up --build   # http://localhost:8080
```

Sin Docker (Node 22.12 o superior):

```bash
npm ci
npm run dev       # http://localhost:5173
npm run lint
npm test
npm run build     # genera dist/
```

## Pipeline

```mermaid
flowchart LR
  A[Commit en feature/*] --> B[Pull request a main]
  B --> C{CI: lint, test, audit, docker-build, trivy}
  C -- rojo --> A
  C -- verde --> D[Aprobación de otro integrante]
  D --> E[Merge a main]
  E --> F[CD: docker build con APP_VERSION]
  F --> G[Imagen en GHCR]
  G --> H[Deploy hook de Render]
  H --> I[curl verifica versión y /healthz]
```

- **CI** (`.github/workflows/ci.yml`): corre en cada PR hacia `main`. `docker-build` además levanta el contenedor, consulta `/healthz` y comprueba que no corre como root.
- **CD** (`.github/workflows/cd.yml`): corre al hacer merge. Publica la imagen etiquetada con el SHA corto, pide a Render desplegarla y espera a que producción muestre esa versión.

## Configuración del despliegue (una sola vez)

1. El primer merge ejecuta el CD: publica la imagen y falla en el deploy porque aún no hay secret. Es esperado.
2. En GitHub → Packages → `pudu-landing` → Package settings, dejar la visibilidad en **Public**.
3. En Render: New → Web Service → **Existing image** → `ghcr.io/im-fran/pudu-landing:<sha corto>`, plan Free, variable `PORT=8080`, Health Check Path `/healthz`.
4. En Render → Settings, copiar el **Deploy Hook**. En GitHub → Settings → Secrets and variables → Actions: secret `RENDER_DEPLOY_HOOK_URL` y variable `PRODUCTION_URL`.
5. Volver a ejecutar el CD (Re-run jobs).

El plan gratuito de Render se duerme tras 15 minutos sin tráfico: abrir la URL unos minutos antes de la demostración.

## Protección de `main`

`./scripts/proteger-main.sh` exige PR, 1 aprobación de otro integrante y los checks `lint`, `test`, `audit`, `docker-build` y `trivy`, también para administradores.

## Demostración en vivo

1. En una rama `feature/*`, poner `banner.enabled: true` en `src/config.js` y hacer commit.
2. Abrir el PR → CI en verde → aprobación → merge.
3. El CD despliega; el banner y la nueva versión del pie se ven en la URL pública.

**Plan B:** si la plataforma de despliegue falla por causas externas, se muestra una ejecución exitosa anterior del CI y del CD. Enlaces y capturas en [docs/plan-b.md](docs/plan-b.md).

## Estructura

```
src/config.js       contenido editable (texto, banner, contacto)
src/render.js       funciones que generan el HTML
src/version.js      formato de la versión
tests/              pruebas (vitest)
Dockerfile          etapa de compilación (Node) y etapa de servicio (nginx sin root)
nginx.conf          puerto 8080, /healthz y caché
```

El pie de página muestra `APP_VERSION`; si no existe, `git describe`, y si no, `dev`.

## Relación con la Evaluación 1

La Evaluación 1 propuso la plataforma de **Pudú Arena** en AWS (GameLift sobre EC2, Cognito, API Gateway, Lambda y DynamoDB, ≈ USD 4.373/mes). Esta evaluación despliega solo la **landing** estática de Pudú Games, por eso la infraestructura es distinta:

- **Alcance:** la landing no necesita servidores de partida ni base de datos; lo que se demuestra es el flujo rama → PR → CI → aprobación → CD.
- **Costo:** Render Free + GHCR + GitHub Actions cuestan $0, frente a miles de dólares al mes de la arquitectura completa.
- **Tiempo:** montar GameLift, FlexMatch y Cognito no cabe en el plazo; un contenedor estático se despliega en minutos.
- **Portabilidad:** la imagen Docker podría correr en un servicio de contenedores de AWS sin cambiar el CI.

Comparación detallada en [docs/relacion-evaluacion-1.md](docs/relacion-evaluacion-1.md).

## Declaración de uso de IA

Se usó Claude Code (Anthropic) como apoyo para generar la configuración de ESLint, los workflows de CI/CD, los archivos de Docker y nginx, el script de protección de `main`, la plantilla de PR y este README. El grupo revisa el resultado y cada integrante debe poder explicar el pipeline y el Dockerfile.
