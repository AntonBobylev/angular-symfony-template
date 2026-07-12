# VARIABLES
DOCKER_COMPOSE := docker compose -f ./docker/docker-compose.yml
INTERACTIVE    := $(shell [ -t 0 ] && echo "-it" || echo "-T")
COMPOSE_EXEC   := $(DOCKER_COMPOSE) exec $(INTERACTIVE)

## --- DOCKER ---
.PHONY: up down start stop rebuild rebuild-php rebuild-node

up:
	@$(DOCKER_COMPOSE) up -d

down:
	@$(DOCKER_COMPOSE) down --remove-orphans

start:
	@$(DOCKER_COMPOSE) start

stop:
	@$(DOCKER_COMPOSE) stop

rebuild:
	@$(DOCKER_COMPOSE) up -d --build

rebuild-php:
	@$(DOCKER_COMPOSE) up -d --build php

rebuild-node:
	@$(DOCKER_COMPOSE) up -d --build node

## --- APPLICATION INIT ---
.PHONY: app-init
app-init: up composer-install front-init
	@echo "Application initialization completed!"

## --- PHP / SYMFONY ---
.PHONY: shell composer-install

shell:
	@$(DOCKER_COMPOSE) exec php bash

composer-install:
	@echo "Installing composer dependencies..."
	@$(COMPOSE_EXEC) php composer install --no-interaction --optimize-autoloader

## --- FRONTEND (Angular) ---
.PHONY: front-shell front-init front-clear front-reinit

front-shell:
	@$(DOCKER_COMPOSE) exec node sh

front-init:
	@echo "Installing npm dependencies..."
	@$(COMPOSE_EXEC) node npm install

front-clear:
	@echo "Cleaning frontend artifacts..."
	@$(COMPOSE_EXEC) node rm -rf ./node_modules ./.angular ./dist

front-reinit: front-clear front-init

## --- LOGS ---
.PHONY: logs logs-nginx logs-php logs-node

logs:
	@$(DOCKER_COMPOSE) logs -f --tail=100

logs-nginx:
	@$(DOCKER_COMPOSE) logs -f --tail=100 server

logs-php:
	@$(DOCKER_COMPOSE) logs -f --tail=100 php

logs-node:
	@$(DOCKER_COMPOSE) logs -f --tail=100 node
