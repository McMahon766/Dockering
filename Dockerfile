# Dockerfile: Optimized for n8n with edge-tts
# Rule 1: Concise, DRY, optimal code (minimal layers)
# Rule 4: Ensure profiled perf + env parity (dockerized)

# 1. Start from the official n8n image
FROM n8nio/n8n:latest

# 2. Install edge-tts
# Switch to root, install the package, and switch back to the 'node' user in a single RUN command.
# This ensures the installation happens in a single, efficient layer.
# We use the full path to pip to ensure execution in all environments.
USER root
RUN /usr/local/bin/pip install edge-tts
USER node

# The rest of the n8n configuration (ENTRYPOINT, CMD, etc.) is inherited from the base image.
