.PHONY: up down build rebuild logs ps restart clean

# Запуск всех контейнеров в фоне
up:
	docker compose up -d

# Сборка образов и запуск
build:
	docker compose up -d --build

# Полная пересборка без кэша (если обновились зависимости)
rebuild:
	docker compose build --no-cache
	docker compose up -d

# Остановка контейнеров
down:
	docker compose down

# Перезапуск сервисов
restart:
	docker compose restart

# Просмотр логов в реальном времени
logs:
	docker compose logs -f

# Логи только бэкенда
logs-back:
	docker compose logs -f backend

# Статус контейнеров
ps:
	docker compose ps

# Остановка и удаление томов БД (осторожно: сотрёт базу!)
clean:
	docker compose down -v
