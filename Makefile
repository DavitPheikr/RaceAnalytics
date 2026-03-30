SHELL := /bin/bash
COMPOSE := docker compose -f docker-compose.yml

.PHONY: help start stop restart logs ps attach_front attach_back \
	start_front start_back make_start_front make_start_back submodule-update

help:
	@echo "RaceAnalytics Docker commands"
	@echo "  make start            - Build and start backend + frontend"
	@echo "  make stop             - Stop and remove all services"
	@echo "  make restart          - Restart all services"
	@echo "  make logs             - Follow logs from all services"
	@echo "  make ps               - Show running services"
	@echo "  make attach_front     - Open shell in frontend container"
	@echo "  make attach_back      - Open shell in backend container"
	@echo "  make start_front      - Start frontend only"
	@echo "  make start_back       - Start backend (SQLite)"
	@echo "  make make_start_front - Alias for start_front"
	@echo "  make make_start_back  - Alias for start_back"
	@echo "  make submodule-update - Legacy no-op (submodules removed)"

start:
	$(COMPOSE) up -d --build

stop:
	$(COMPOSE) down

restart:
	$(COMPOSE) down
	$(COMPOSE) up -d --build

logs:
	$(COMPOSE) logs -f --tail=200

ps:
	$(COMPOSE) ps

attach_front:
	$(COMPOSE) exec frontend bash

attach_back:
	$(COMPOSE) exec backend bash

start_front:
	$(COMPOSE) up -d --build frontend

start_back:
	$(COMPOSE) up -d --build backend

make_start_front: start_front

make_start_back: start_back

submodule-update:
	@echo "No git submodules configured. backend/frontend are regular directories."
