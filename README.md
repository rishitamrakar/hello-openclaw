# Hello OpenClaw

Run [OpenClaw](https://github.com/openclaw/openclaw) locally inside Docker — isolated, clean, easy to tear down.

## What is OpenClaw?

A personal AI assistant that runs on your machine and connects to messaging channels (WhatsApp, Telegram, Slack, Discord, etc.). Built on [Pi's](https://github.com/badlogic/pi-mono) agent runtime.

## Prerequisites

- **Docker Desktop** — [Download here](https://www.docker.com/products/docker-desktop/) for Mac/Windows/Linux. Install it, open the app, and make sure Docker is running.

Verify with:

```bash
docker --version
docker compose version
```

Both should print a version number. If not, restart Docker Desktop.

## Quick Start

### 1. Setup

```bash
cp .env.example .env
# Edit .env and add your API key
```

### 2. Build and run

```bash
docker compose up -d
```

### 3. Open WebChat

Open this in your browser:

```
http://localhost:18789/#token=my-local-token
```

The token auto-fills from the URL. Click **Connect** and start chatting.

> If you changed `OPENCLAW_GATEWAY_TOKEN` in `.env`, use that value instead of `my-local-token`.

### 4. Stop

```bash
docker compose down
```

### 5. Stop and remove all data

```bash
docker compose down -v
```

## What's in the box

| File | What it does |
|------|-------------|
| `Dockerfile` | Installs OpenClaw on Node 24 |
| `docker-compose.yml` | Runs the Gateway on port 18789, persists config in a Docker volume |
| `.env.example` | Template for your API keys |

## Make it yours

Out of the box OpenClaw is a generic assistant. You can personalise it with workspace files — personality, your info, operating rules, memory.

See [docs/personalisation.md](docs/personalisation.md) for the full guide.

## Adding channels

WebChat works out of the box. For other channels (Telegram, Slack, etc.), you'll need to configure them via the OpenClaw CLI inside the container:

```bash
docker exec -it openclaw openclaw onboard
```

Follow the prompts to connect your channels.

## Useful commands

```bash
# View logs
docker compose logs -f

# Shell into the container
docker exec -it openclaw bash

# Check OpenClaw status
docker exec -it openclaw openclaw doctor
```
