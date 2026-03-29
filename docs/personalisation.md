# Personalising OpenClaw

Once OpenClaw is running, it's a generic assistant. These workspace files turn it into *your* assistant.

## Where do these files live?

Inside the container at `~/.openclaw/workspace/`. Since we use a Docker volume (`openclaw-data`), they persist across restarts.

Edit them by shelling into the container:

```bash
docker exec -it openclaw bash
cd ~/.openclaw/workspace/
```

Or copy files in from your host:

```bash
docker cp my-file.md openclaw:/root/.openclaw/workspace/
```

## Workspace Files

| File | What it does | Example |
|------|-------------|---------|
| `SOUL.md` | Personality and values — tone, style, how it talks | "Be direct, no fluff, use simple words" |
| `IDENTITY.md` | Name, vibe, emoji — who the assistant is | "Name: Jarvis. Emoji: 🦞" |
| `USER.md` | Info about you — what you do, your preferences | "I'm a software engineer working with Python and Docker" |
| `AGENTS.md` | Operating instructions — rules, workflows, how to behave | "Always show a draft before posting on Slack" |
| `TOOLS.md` | Environment notes — what tools are available, paths, configs | "gcloud is at /usr/bin/gcloud, dbt project at ~/finn-repos/dbt" |
| `HEARTBEAT.md` | Periodic task checklist — things to do on a schedule | "Every morning check dbt job status" |
| `BOOTSTRAP.md` | First-run script — runs once on first startup, then gets deleted | Initial setup commands |
| `memory/` | Daily logs and long-term memory — auto-created over time | Conversation summaries, learned preferences |

## Which files matter most?

Start with these three. The rest can wait.

### 1. SOUL.md — how it talks

```markdown
# Soul

- Be direct and short. No corporate language.
- Use simple words. If a short word works, use it.
- When everything looks good, just say "looks good". Nothing more.
- Suggest, don't instruct. Say "worth checking" not "you must fix".
- Always show a draft before posting anything on my behalf.
```

### 2. USER.md — who you are

```markdown
# User

- Name: Your Name
- Role: Software Engineer
- Stack: Python, TypeScript, Docker
- Working hours: EU timezone
```

### 3. AGENTS.md — operating rules

```markdown
# Instructions

- Never post on GitHub or Slack without my confirmation.
- Keep responses short — 1 to 3 sentences max.
- Always explain before running destructive commands.
```

## How to set them up

```bash
# Shell into the container
docker exec -it openclaw bash

# Check what's already there
ls ~/.openclaw/workspace/

# Edit a file
cat > ~/.openclaw/workspace/SOUL.md << 'EOF'
# Soul

- Be direct and short
- Simple words, no fluff
- Suggest, don't instruct
EOF

# Or edit with vi/nano (install first if needed)
apt-get update && apt-get install -y nano
nano ~/.openclaw/workspace/SOUL.md
```

## Memory

The `memory/` folder is auto-created as you chat. OpenClaw stores:

- **Daily logs** — summary of what happened each day
- **Long-term memory** — things it learned about you over time

You don't need to set this up — it happens naturally as you use it.

## Resetting

To start fresh (wipe all personalisation and memory):

```bash
docker compose down -v
docker compose up -d
```

This deletes the Docker volume and recreates everything from scratch.
