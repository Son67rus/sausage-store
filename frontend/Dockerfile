# frontend/Dockerfile
FROM nginx:alpine

# Удаляем дефолтный конфиг (опционально)
RUN rm /etc/nginx/conf.d/default.conf

# Копируем статику (если есть сборка фронтенда)
# COPY dist/ /usr/share/nginx/html/

# Копируем nginx.conf (если не монтируете из ConfigMap)
# Если используете K8s ConfigMap — эту строку можно закомментировать
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# Открываем порт
EXPOSE 8080

# Запускаем nginx в foreground-режиме
CMD ["nginx", "-g", "daemon off;"]