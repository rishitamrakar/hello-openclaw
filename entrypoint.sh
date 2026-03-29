#!/bin/bash
set -e

CONFIG_DIR="/root/.openclaw"
CONFIG_FILE="$CONFIG_DIR/openclaw.json"

# Create config if it doesn't exist
if [ ! -f "$CONFIG_FILE" ]; then
    mkdir -p "$CONFIG_DIR"
    cat > "$CONFIG_FILE" << 'EOF'
{
  "gateway": {
    "mode": "local",
    "bind": "lan",
    "auth": {
      "mode": "token"
    },
    "controlUi": {
      "allowedOrigins": ["http://localhost:18789"],
      "dangerouslyDisableDeviceAuth": true
    }
  }
}
EOF
    echo "Created initial config"
fi

exec openclaw gateway --port 18789 --auth token
