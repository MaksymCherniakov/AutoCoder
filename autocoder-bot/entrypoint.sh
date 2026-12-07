#!/bin/sh
# Entrypoint for the web service container.
# Prepares the runtime environment and starts the web server.
set -eu

echo "[entrypoint] Starting Python web service..."
echo "[entrypoint] Python version: $(python --version 2>&1)"
echo "[entrypoint] Listening on port ${PORT:-8000} with ${WEB_CONCURRENCY:-2} worker(s)"

# If no command is supplied, start the production server.
# Otherwise, execute the supplied command (useful for debugging or one-off tasks).
if [ "$#" -eq 0 ]; then
    exec gunicorn app.main:app \
        --worker-class uvicorn.workers.UvicornWorker \
        --workers "${WEB_CONCURRENCY:-2}" \
        --bind "0.0.0.0:${PORT:-8000}" \
        --access-logfile - \
        --error-logfile -
fi

exec "$@"
