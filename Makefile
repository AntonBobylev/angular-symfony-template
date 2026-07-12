DOCKER_COMPOSE := docker compose -f ./docker/docker-compose.yml
INTERACTIVE := $(shell [ -t 0 ] && echo "-it" || echo "-T")
COMPOSE_EXEC := $(DOCKER_COMPOSE) exec $(INTERACTIVE)

## DOCKER
.PHONY: up
up:
	@$(DOCKER_COMPOSE) up -d

.PHONY: down
down:
	@$(DOCKER_COMPOSE) down --remove-orphans

.PHONY: start
start:
	@$(DOCKER_COMPOSE) start

.PHONY: stop
stop:
	@$(DOCKER_COMPOSE) stop

.PHONY: rebuild
rebuild:
	@$(DOCKER_COMPOSE) up -d --build

.PHONY: rebuild-php
rebuild-php:
	@$(DOCKER_COMPOSE) up -d --build php

.PHONY: rebuild-node
rebuild-node:
	@$(DOCKER_COMPOSE) up -d --build node

# APPLICATION
.PHONY: app-init
app-init: up composer-install front-init
	@echo "Application initialization completed!"

## PHP / SYMFONY
.PHONY: shell
shell:
	@$(DOCKER_COMPOSE) exec php bash

.PHONY: composer-install
composer-install:
	@echo "Installing composer dependencies..."
	@$(COMPOSE_EXEC) php composer install --no-interaction --optimize-autoloader

## FRONT (Node.js / Angular)
.PHONY: front-shell
front-shell:
	@$(DOCKER_COMPOSE) exec node sh

.PHONY: front-init
front-init:
	@echo "Installing npm dependencies..."
	@$(COMPOSE_EXEC) node npm install

.PHONY: front-clear
front-clear:
	@echo "Cleaning frontend artifacts..."
	@$(COMPOSE_EXEC) node rm -rf ./node_modules ./.angular ./dist

.PHONY: front-reinit
front-reinit: front-clear front-init

.PHONY: front-build
front-build:
	@echo "Building Angular application..."
	@$(COMPOSE_EXEC) node ng build --output-path=../public/frontend
	@echo "Frontend build deployed to public/frontend!"

.PHONY: front-dev
front-dev:
	@echo "Starting Angular dev server..."
	@$(COMPOSE_EXEC) node npm run start

.PHONY: front-watch
front-watch:
	@echo "Building Angular application in watch mode..."
	@$(COMPOSE_EXEC) node npm run watch
