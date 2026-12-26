# Static build served by nginx (optional local mirror of the GitHub Pages site).
# Astro 7 needs Node >= 22.23.4. The tag names the minor version, so a stale local node:22-alpine cannot be used.
FROM node:22.24-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx/nginx-unprivileged:1.30.9-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080
