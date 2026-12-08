# Python Web Service

A containerized Python web service built with Flask and served by Gunicorn. The image uses a multi-stage Docker build, runs as a non-root user, and includes a container health check.

## Project Structure

```
.
├── app/
│   └── main.py          # Application entry point
├── Dockerfile           # Multi-stage container build
├── .dockerignore        # Files excluded from the Docker build context
├── entrypoint.sh        # Container startup script
├── requirements.txt     # Pinned Python dependencies
└── README.md
```

## Prerequisites

- Docker 20.10 or later
- Python 3.12 (only needed for local development)

## Local Development

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
gunicorn --bind 0.0.0.0:8000 app.main:app
```

## Build the Image

```bash
docker build -t python-web-service:latest .
```

To use a different Python base image version:

```bash
docker build --build-arg PYTHON_VERSION=3.11-slim -t python-web-service:latest .
```

## Run the Container

```bash
docker run --rm -p 8000:8000 python-web-service:latest
```

Override the runtime configuration with environment variables:

| Variable          | Default | Description                          |
|-------------------|---------|--------------------------------------|
| `PORT`            | `8000`  | Port the server listens on           |
| `WEB_CONCURRENCY` | `2`     | Number of Gunicorn worker processes  |
| `LOG_LEVEL`       | `info`  | Gunicorn log level                   |
| `APP_VERSION`     | `dev`   | Version reported by the root endpoint |

```bash
docker run --rm -p 8080:8080 -e PORT=8080 -e WEB_CONCURRENCY=4 python-web-service:latest
```

## Endpoints

- `GET /`: Service information
- `GET /health`: Health check, returns `{"status": "ok"}`

Verify the service:

```bash
curl http://localhost:8000/health
```

## Container Health

The image includes a `HEALTHCHECK` that calls `/health` every 30 seconds. Check the status with:

```bash
docker ps
```

## Security Notes

- The container runs as a non-root system user.
- Secrets must be supplied at runtime (for example, via environment variables or a secrets manager) and never copied into the image.
- `.dockerignore` excludes version control data, virtual environments, and `.env` files from the build context.
