# === Этап сборки ===
FROM maven:3.9.3-eclipse-temurin-20-alpine AS builder

ARG VERSION
WORKDIR /usr/src/app
COPY ./src ./src
COPY pom.xml ./
RUN wget -O YandexInternalRootCA.crt https://storage.yandexcloud.net/cloud-certs/CA.pem \
    && mvn package -Dversion.application=${VERSION} -Dmaven.test.skip=true

# === Этап 2: релиз ===
FROM eclipse-temurin:17-jre-alpine

RUN apk add --no-cache curl

ARG VERSION
WORKDIR /app

# Копируем из ЭТАПА builder
COPY --from=builder /usr/src/app/YandexInternalRootCA.crt .
COPY --from=builder /usr/src/app/target/sausage-store-${VERSION}.jar ./sausage-store.jar
RUN keytool -importcert -file YandexInternalRootCA.crt \
    -alias yandex -cacerts -storepass changeit -noprompt \
    && rm -rf YandexInternalRootCA.crt \
    && addgroup --system jaruser \
    && adduser -S -s /bin/false -G jaruser jaruser -D -H

# Копируем JAR
COPY --chown=jaruser:jaruser \
     --from=builder /usr/src/app/target/sausage-store-${VERSION}.jar ./sausage-store.jar

EXPOSE 8080

USER jaruser

# Healthcheck для blue-green деплоя
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
  CMD curl -f http://localhost:8080/actuator/health || exit 1

ENTRYPOINT ["java", "-jar", "-Dmyserver.bindPort=8080", "/app/sausage-store.jar"]