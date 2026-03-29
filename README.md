# Hello OpenClaw

A quick way to try [OpenClaw](https://github.com/openclaw/openclaw) — your own personal AI assistant — running inside Docker.

## Why Docker?

If you're new to OpenClaw, running it directly on your machine means it has full access to your system. Docker keeps everything sandboxed — if something goes wrong, it stays in the container. Nothing on your machine gets touched.

Once you're comfortable with how it works, you can always switch to running it directly.

## Prerequisites

- **Docker Desktop** — [Download here](https://www.docker.com/products/docker-desktop/) for Mac/Windows/Linux. Install it, open the app, and make sure Docker is running.

Verify with:

```bash
docker --version
docker compose version
```

Both should print a version number. If not, restart Docker Desktop.

## Quick Start

### 1. Clone and setup

```bash
git clone https://github.com/rishitamrakar/hello-openclaw.git
cd hello-openclaw
cp .env.example .env
```

Edit `.env` and add your API key (e.g. Anthropic, OpenAI).

### 2. Build and run

```bash
docker compose up -d
```

First build takes about a minute.

### 3. Open in browser

```
http://localhost:18789/#token=my-local-token
```

Click **Connect** and start chatting.

> If you changed `OPENCLAW_GATEWAY_TOKEN` in `.env`, use that value instead of `my-local-token`.

### 4. Stop

```bash
docker compose down
```

### 5. Stop and remove all data

```bash
docker compose down -v
```

## Running without Docker

If you want full access to your local tools and files, you can run OpenClaw directly on your machine.

See [docs/bare-metal.md](docs/bare-metal.md) for the setup guide.

## Make it yours

Out of the box OpenClaw is a generic assistant. You can personalise it — give it a personality, tell it about yourself, set rules for how it should behave.

See [docs/personalisation.md](docs/personalisation.md) for the full guide.

## Adding channels

WebChat works out of the box. For other channels (Telegram, Slack, etc.), configure them via the CLI inside the container:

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

## What's in the box

| File | What it does |
|------|-------------|
| `Dockerfile` | Installs OpenClaw on Node 24 |
| `docker-compose.yml` | Runs the Gateway on port 18789, persists config in a Docker volume |
| `entrypoint.sh` | Sets up initial config (bind address, auth, origins) |
| `.env.example` | Template for your API keys and gateway token |
| `docs/personalisation.md` | Guide to personalising your assistant |
