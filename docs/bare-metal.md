# Running OpenClaw Directly on Your Machine

If you've tried the Docker setup and want full access to your local tools and files, you can run OpenClaw directly.

## When to use this over Docker

- You want OpenClaw to access your local tools (git, gcloud, kubectl, etc.)
- You want to connect it to your project directories without mounting volumes
- You plan to use it as a daily assistant, not just trying it out

## Prerequisites

- **Node.js 24** (recommended) or Node.js 22.16+

Check with:

```bash
node --version
```

If you don't have Node.js, install via [nvm](https://github.com/nvm-sh/nvm):

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash
nvm install 24
```

## Install

```bash
npm install -g openclaw@latest
```

Verify:

```bash
openclaw --version
```

## Setup

Run the onboarding wizard:

```bash
openclaw onboard
```

This walks you through:
- Gateway config (local mode)
- API key setup (Anthropic, OpenAI, etc.)
- Workspace creation
- Optional channel setup (Telegram, Slack, etc.)

## Start and Stop

```bash
# Start (foreground — stops when you close terminal or Ctrl+C)
openclaw gateway run

# Or install as a background service (auto-starts on boot)
openclaw gateway install
openclaw gateway start

# Stop the service
openclaw gateway stop

# Uninstall the service
openclaw gateway uninstall
```

## Open in Browser

Get your dashboard URL:

```bash
openclaw dashboard
```

It prints something like:

```
http://localhost:18789/#token=your-token-here
```

Open that in your browser.

## Talk from Terminal

You don't have to use the browser. Talk directly from terminal:

```bash
openclaw agent --message "What time is it in Berlin?"
```

## Personalisation

Same as Docker — edit the workspace files to make it yours:

```bash
cd ~/.openclaw/workspace/
```

See [personalisation.md](personalisation.md) for the full guide.

## Connecting Channels (Phone Access)

To reach OpenClaw from your phone, connect a messaging channel:

```bash
# Telegram (easiest)
openclaw channels add --channel telegram --token <your-bot-token>

# WhatsApp
openclaw channels login --channel whatsapp
```

For Telegram, create a bot via [@BotFather](https://t.me/BotFather) first.

## Useful Commands

```bash
# Check health
openclaw doctor

# View logs
openclaw gateway logs

# List connected channels
openclaw channels list

# Update to latest version
npm update -g openclaw@latest
```

## Uninstall

```bash
# Stop service if running
openclaw gateway stop
openclaw gateway uninstall

# Remove
npm uninstall -g openclaw

# Remove all data (config, sessions, memory)
rm -rf ~/.openclaw
```

## Docker vs Bare Metal

| | Docker | Bare Metal |
|---|---|---|
| Safety | Sandboxed — can't touch your system | Full access to your machine |
| Local tools | Need to mount each one | Everything available |
| Setup | `docker compose up` | `openclaw onboard` |
| Start/stop | `docker compose up/down` | `openclaw gateway start/stop` |
| Performance | Slight overhead | Native speed |
| Best for | Trying out, exploring | Daily use, real work |
