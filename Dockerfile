# Etapa 1: compila la landing (Node solo existe aquí, no en la imagen final).
# Versión exacta + digest: la imagen base no cambia aunque se publique otra con la misma etiqueta.
# Van directo en el FROM (no en ARG) para que Dependabot las detecte y proponga actualizaciones.
FROM node:26.15.0-alpine3.25@sha256:86e5f875d14818ce8131f24a3e8936c20694140045b8f03b645e60534852424e AS build
WORKDIR /app
# Primero los manifiestos: la capa de dependencias se reutiliza si no cambian.
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
# Versión que se muestra en el pie de página (la entrega el CI/CD).
ARG APP_VERSION=dev
ENV APP_VERSION=$APP_VERSION
RUN npm run build

# Etapa 2: solo nginx y los archivos estáticos, como usuario no root (puerto 8080).
FROM nginxinc/nginx-unprivileged:1.30.6-alpine-slim@sha256:5d8bb9437d74a600ec5dbf90c035451c724dc33eac8d3a71078f6f8612c345f6
# Metadatos OCI: de dónde viene la imagen y qué commit/versión es.
ARG APP_VERSION=dev
LABEL org.opencontainers.image.source="https://github.com/Im-Fran/pudu-landing" \
      org.opencontainers.image.revision="${APP_VERSION}" \
      org.opencontainers.image.version="${APP_VERSION}" \
      org.opencontainers.image.title="pudu-landing"
# Parches de seguridad que la imagen base todavía no trae (los exige trivy en el CI).
# La base fija la versión de nginx, así que se sube aparte desde el repositorio de nginx.org.
USER root
RUN apk upgrade --no-cache \
 && apk add --no-cache --repositories-file /dev/null \
      -X "https://nginx.org/packages/alpine/v$(cut -d. -f1,2 /etc/alpine-release)/main" 'nginx>=1.30.8'
USER 101
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY security-headers.conf /etc/nginx/snippets/security-headers.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
# Si /healthz deja de responder, Docker marca el contenedor como unhealthy.
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1:8080/healthz || exit 1
