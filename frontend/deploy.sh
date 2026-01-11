#!/bin/bash
set -e

IMAGE="${CI_REGISTRY_IMAGE}/sausage-frontend:${VERSION}"
CONTAINER_NAME="sausage-frontend"

echo "🔍 Deploying frontend from image: $IMAGE"

# Логин
echo "$CI_REGISTRY_PASSWORD" | docker login -u "$CI_REGISTRY_USER" --password-stdin "$CI_REGISTRY"

# Сеть (должна быть создана бэкендом, но на всякий — проверим)
docker network inspect sausage_network >/dev/null 2>&1 || docker network create sausage_network

# Очистка порта 80
docker ps -q --filter publish=80 | xargs -r docker kill
sleep 1

# Очистка старого фронтенда
docker stop "$CONTAINER_NAME" 2>/dev/null || true
docker rm "$CONTAINER_NAME" 2>/dev/null || true

# Запуск
docker run -d \
  --name "$CONTAINER_NAME" \
  --network sausage_network \
  -p 80:80 \
  --restart=always \
  "$IMAGE"

echo "✅ Frontend deployed"