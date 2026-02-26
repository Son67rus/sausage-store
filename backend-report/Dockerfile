# backend-report/Dockerfile
FROM python:3.11-slim

WORKDIR /app

# Копируем зависимости сначала для кэширования
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем код приложения
COPY . .

# PORT берётся из env var, по умолчанию 8080
EXPOSE 8080

# Запускаем приложение
CMD ["python", "app.py"]