# === Stage 1: сборка фронтенда ===
FROM node:16.20.0-alpine3.18 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --no-audit --progress=false
COPY . .
RUN npm run build  # ← предполагается, что build кладёт артефакты в ./dist или ./build

# === Stage 2: финальный образ ===
FROM nginx:stable-alpine3.17-slim

# Копируем Nginx-конфиг
COPY default.conf /etc/nginx/conf.d/default.conf

# Копируем сборку фронтенда в дефолтную папку Nginx
# ← уточните путь к артефактам! Примеры:
#   React:   builder:/app/build
#   Vue:     builder:/app/dist
#   Angular: builder:/app/dist/frontend
COPY --from=builder /app/dist /usr/share/nginx/html

# Порт не обязателен в Dockerfile, но для ясности:
EXPOSE 80

# Запуск Nginx в foreground (по умолчанию в этом образе так и есть)
CMD ["nginx", "-g", "daemon off;"]