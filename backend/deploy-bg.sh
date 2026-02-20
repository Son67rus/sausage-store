#!/bin/sh
set -e

echo "🔍 Checking which backend is active..."

ACTIVE=""
if docker compose ps --services --status running | grep -q backend-blue; then
  ACTIVE="blue"
elif docker compose ps --services --status running | grep -q backend-green; then
  ACTIVE="green"
else
  echo "⚠️ No active backend found. Defaulting to blue."
  ACTIVE="blue"
fi

echo "✅ Active backend: $ACTIVE"

# Определяем, какой контейнер нужно обновлять
if [ "$ACTIVE" = "blue" ]; then
  TO_DEPLOY="green"
  TO_STOP="blue"
else
  TO_DEPLOY="blue"
  TO_STOP="green"
fi

echo "🔄 Deploying new version to $TO_DEPLOY..."

# Останавливаем старую версию нового цвета (если запущена)
if docker compose ps --services --status running | grep -q "backend-$TO_DEPLOY"; then
  echo "🛑 Stopping existing backend-$TO_DEPLOY..."
  docker compose stop backend-$TO_DEPLOY
fi

# Запускаем новый контейнер
echo "🚀 Starting backend-$TO_DEPLOY with new image..."
docker compose up -d backend-$TO_DEPLOY

# Ждём, пока статус станет healthy
echo "⏳ Waiting for backend-$TO_DEPLOY to become healthy..."
ATTEMPTS=0
MAX_ATTEMPTS=20
while [ $ATTEMPTS -lt $MAX_ATTEMPTS ]; do
  if docker inspect "sausage-store-backend-$TO_DEPLOY-1" | jq -r '.[0].State.Health.Status' 2>/dev/null | grep -q "healthy"; then
    echo "✅ backend-$TO_DEPLOY is healthy!"
    break
  fi
  ATTEMPTS=$((ATTEMPTS+1))
  sleep 5
done

if [ $ATTEMPTS -eq $MAX_ATTEMPTS ]; then
  echo "❌ backend-$TO_DEPLOY failed to become healthy. Rolling back."
  docker compose stop backend-$TO_DEPLOY
  exit 1
fi

# Останавливаем старый активный контейнер
echo "🛑 Stopping old backend-$TO_STOP..."
docker compose stop backend-$TO_STOP

echo "🎉 Blue-green deployment completed! New version is running on $TO_DEPLOY."