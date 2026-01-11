# Stage 1: сборка
FROM node:16.9-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
RUN npm run build

# Stage 2: production-образ на основе nginx
FROM nginx:alpine

# Копируем собранную статику
COPY --from=builder /app/dist /usr/share/nginx/html

# 👇 Копируем кастомный конфиг Nginx (должен лежать в корне проекта рядом с Dockerfile)
COPY default.conf /etc/nginx/conf.d/default.conf

# (опционально) Удаляем стандартный конфиг, если он присутствует и мешает
# RUN rm -f /etc/nginx/conf.d/default.conf  # ← не нужно, если вы его перезаписываете
# Но если в базовом образе уже есть default.conf — лучше перезаписать явно, как выше.

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]