# Angular 22 & Symfony 8 Docker Template

A modern, production-ready, and resilient full-stack development environment wrapped completely in Docker. This skeleton brings Angular and Symfony together under a single unified port using Nginx as a reverse proxy.

Feel free to fork this repository, download it, or use it as a base for your own projects. It is completely open-source and free to use! (If you find it helpful, dropping a ⭐ on GitHub would be highly appreciated!).

## 🚀 Key Features

* **Unified Routing (Nginx Proxy):** Both frontend and backend are bound to a single local port, preventing any CORS issues out of the box.
* **Angular 22 Frontend:** Running in watch mode with Hot Module Replacement (HMR). Any code changes instantly reflect in your browser.
* **Symfony 8 Backend:** Powered by **PHP 8.4-fpm**, completely ready for building robust REST APIs or GraphQL endpoints.
* **WSL & IDE Friendly:** Optimized container permissions to eliminate any file-locking or read-only headaches inside VS Code or PhpStorm.

## 🌐 Local Architecture

Once the containers are up, the project is structured as follows:

| Endpoint | Service | Description |
| --- | --- | --- |
| `http://localhost:8088/` | **Angular 22** | Single Page Application (Watch Mode) |
| `http://localhost:8088/api` | **Symfony 8** | API Gateway (Points to `ApiHomeController`) |

> 💡 **Current API Status:** The root `/api` endpoint is successfully wired and currently outputs a placeholder string: `// TODO: implement me`. The skeleton is 100% ready for your custom business logic.

---

## 🛠️ Quick Start & Commands

The project includes a robust `Makefile` to handle all Docker operations smoothly.

### 1. Environment Setup (Mandatory)
Before starting, you need to create your local environment file from the distribution template. Run this command in your terminal:

```bash
cp docker/.env.dist docker/.env
```

⚠️ Note: Open docker/.env and verify the variables (such as application ports, default user IDs, or paths) to match your local setup if necessary.

### 2. First-Time Initialization

Once your .env file is ready, spin up the containers and install all dependencies (Composer & NPM) automatically by running:
```bash
make app-init
```

### 3. Essential Management
- Start Environment: make start or make up
- Stop Environment: make stop or make down
- Hard Rebuild: make rebuild (rebuilds all containers)

### 4. 📊 Real-Time Logs
No need to search through chaotic outputs. Stream logs instantly for specific services:
- All Services: make logs (shows the last 100 lines and streams live changes)
- Nginx Only: make logs-nginx
- Symfony Only: make logs-php
- Angular Only: make logs-node
