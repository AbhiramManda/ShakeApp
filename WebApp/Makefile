# Makefile for Docker operations

.PHONY: help build up down restart logs clean dev prod

help: ## Show this help message
	@echo 'Usage: make [target]'
	@echo ''
	@echo 'Available targets:'
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-15s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

build: ## Build Docker images
	docker-compose build

up: ## Start services in production mode
	docker-compose up -d

down: ## Stop and remove containers
	docker-compose down

restart: ## Restart all services
	docker-compose restart

logs: ## Show logs from all services
	docker-compose logs -f

logs-backend: ## Show backend logs
	docker-compose logs -f backend

logs-frontend: ## Show frontend logs
	docker-compose logs -f frontend

dev: ## Start services in development mode
	docker-compose -f docker-compose.dev.yml up

dev-build: ## Build development images
	docker-compose -f docker-compose.dev.yml build

dev-down: ## Stop development containers
	docker-compose -f docker-compose.dev.yml down

clean: ## Remove containers, networks, and volumes
	docker-compose down -v
	docker system prune -f

ps: ## Show running containers
	docker-compose ps

rebuild: ## Rebuild images without cache
	docker-compose build --no-cache

stop: ## Stop all services
	docker-compose stop

start: ## Start stopped services
	docker-compose start
