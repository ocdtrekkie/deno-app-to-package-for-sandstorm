#!/bin/bash
set -euo pipefail

# Set up environment
export DENO_INSTALL="/opt/.deno"
export DENO_DIR="/opt/.deno"
export PATH="$DENO_INSTALL/bin:$PATH"
export PORT="${PORT:-8000}"

# Change to app directory
cd /opt/app

# Run the Deno application
exec deno run --allow-read --allow-net --allow-env main.ts
