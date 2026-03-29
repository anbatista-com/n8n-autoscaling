#!/bin/bash
# Export all non-comment, non-empty lines from .env
set -a
source .env
set +a

# Unset explicitly empty variables so docker stack interpolation uses the default fallback
if [ -z "$TAILSCALE_IP" ]; then
  unset TAILSCALE_IP
fi

# Deploy the stack. docker stack deploy will now correctly substitute the local env vars
docker stack deploy -c docker-compose-swarm.yml n8n
