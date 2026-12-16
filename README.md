# Упаковка в Docker Compose

[![Push to Docker Hub](https://github.com)](https://github.com)
[![hexlet-check](https://github.com)](https://github.com)

Автоматизация развертывания и обновления локального окружения с помощью Docker Compose, GitHub Actions (CI) и Makefile.

## Требования

* Docker и Docker Compose v2+
* Make

## Быстрый старт (разработка)

1. Клонируйте репозиторий и перейдите в директорию проекта:
   ```bash
   git clone https://github.com
   cd devops-for-developers-project-74
   ```

2. Подготовьте окружение (создаст `.env` из `.env.example`, установит зависимости и соберёт ассеты):
   ```bash
   make setup
   ```

3. Запустите приложение:
   ```bash
   make dev
   ```

4. Откройте в браузере `https://localhost` (примите самоподписной TLS-сертификат).

## Тестирование

Запуск тестов в изолированном окружении Docker Compose (с отдельной базой данных и автоматической очисткой томов):

```bash
make test
```

Для CI используется команда:

```bash
make ci
```

## Docker-образ

Продакшен-образ публикуется на Docker Hub в репозиторий **`sharkas/devops-for-developers-project-74`** при каждом пуше в ветку `main`.

Образ собирается с двумя тегами:
* `sharkas/devops-for-developers-project-74:latest` — последняя стабильная сборка;
* `sharkas/devops-for-developers-project-74:<commit-sha>` — тег с полным хэшем коммита Git, из которого собран образ.

Посмотреть метаданные, digest и хэш коммита конкретного образа можно командой:

```bash
docker buildx imagetools inspect sharkas/devops-for-developers-project-74:<commit-sha>
```
