-include .env

.PHONY: help up down restart rebuild logs ps

help:
	@echo "up       - jalankan adminer"
	@echo "down     - stop + hapus container"
	@echo "restart  - down lalu up"
	@echo "rebuild  - pull image terbaru + recreate"
	@echo "logs     - ikuti log adminer"
	@echo "ps       - status container"

up:
	docker compose up -d

down:
	docker compose down --remove-orphans

restart: down up

rebuild:
	docker compose pull
	docker compose up -d --force-recreate

logs:
	docker compose logs -f adminer

ps:
	docker compose ps
