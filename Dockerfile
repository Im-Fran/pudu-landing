# Etapa 1: compila la landing (Node solo existe aquí, no en la imagen final).
FROM node:26-alpine AS build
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
FROM nginxinc/nginx-unprivileged:stable-alpine-slim
# Parches de seguridad que la imagen base todavía no trae (los exige trivy en el CI).
# La base fija la versión de nginx, así que se sube aparte desde el repositorio de nginx.org.
USER root
RUN apk upgrade --no-cache \
 && apk add --no-cache --repositories-file /dev/null \
      -X "https://nginx.org/packages/alpine/v$(cut -d. -f1,2 /etc/alpine-release)/main" 'nginx>=1.30.8'
USER 101
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
