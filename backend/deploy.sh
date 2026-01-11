#!/bin/bash
set -e

IMAGE="${CI_REGISTRY_IMAGE}/sausage-backend:${VERSION}"
CONTAINER_NAME="sausage-backend"

echo "🔍 Deploying backend from image: $IMAGE"

# Логин в registry
echo "$CI_REGISTRY_PASSWORD" | docker login -u "$CI_REGISTRY_USER" --password-stdin "$CI_REGISTRY"

# Сеть
docker network inspect sausage_network >/dev/null 2>&1 || docker network create sausage_network

# Очистка
docker stop "$CONTAINER_NAME" 2>/dev/null || true
docker rm "$CONTAINER_NAME" 2>/dev/null || true

# Запуск
docker run -d \
  --name "$CONTAINER_NAME" \
  --network sausage_network \
  -p 8080:8080 \
  -e SPRING_DATASOURCE_URL="$SPRING_DATASOURCE_URL" \
  -e SPRING_DATASOURCE_USERNAME="$SPRING_DATASOURCE_USERNAME" \
  -e SPRING_DATASOURCE_PASSWORD="$SPRING_DATASOURCE_PASSWORD" \
  -e SPRING_DATA_MONGODB_URI="$SPRING_DATA_MONGODB_URI" \
  "$IMAGE"

echo "✅ Backend deployed"