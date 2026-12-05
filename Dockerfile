# Etapa 1: compila la landing (Node solo existe aquí, no en la imagen final).
FROM node:22-alpine AS build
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
FROM nginxinc/nginx-unprivileged:stable-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
