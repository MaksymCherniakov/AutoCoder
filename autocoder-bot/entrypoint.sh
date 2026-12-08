#!/bin/sh
# Container entrypoint: prepares the environment and starts the web server.
set -eu

# Apply defaults for runtime configuration
PORT="${PORT:-8000}"
WEB_CONCURRENCY="${WEB_CONCURRENCY:-2}"
LOG_LEVEL="${LOG_LEVEL:-info}"
export PORT WEB_CONCURRENCY LOG_LEVEL

echo "[entrypoint] Preparing environment..."

# Validate configuration before starting
case "$PORT" in
    ''|*[!0-9]*)
        echo "[entrypoint] ERROR: PORT must be a positive integer, got '$PORT'" >&2
        exit 1
        ;;
esac

echo "[entrypoint] Service configuration: port=${PORT}, workers=${WEB_CONCURRENCY}, log_level=${LOG_LEVEL}"
echo "[entrypoint] Starting Python web service..."

# Use the provided command, or fall back to the default gunicorn server
if [ "$#" -eq 0 ]; then
    set -- gunicorn \
        --bind "0.0.0.0:${PORT}" \
        --workers "${WEB_CONCURRENCY}" \
        --log-level "${LOG_LEVEL}" \
        --access-logfile - \
        --error-logfile - \
        app.main:app
fi

# Replace the shell with the server process so it receives signals directly
exec "$@"
