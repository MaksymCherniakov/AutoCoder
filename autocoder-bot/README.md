# Python Web Service

A containerized Python web service built with FastAPI, served by Gunicorn with Uvicorn workers.

## Project Structure

```
.
├── app/
│   ├── __init__.py
│   └── main.py          # Application entry point
├── Dockerfile           # Multi-stage container build
├── entrypoint.sh        # Container startup script
├── requirements.txt     # Pinned Python dependencies
├── .dockerignore        # Files excluded from the Docker build context
└── README.md
```

## Prerequisites

- Docker 20.10 or later
- (Optional, for local development) Python 3.12 or later

## Local Development

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

## Building the Image

```bash
docker build -t python-web-service:latest .
```

## Running the Container

```bash
docker run --rm -p 8000:8000 python-web-service:latest
```

To override runtime settings:

```bash
docker run --rm -p 8080:8080 \
  -e PORT=8080 \
  -e WEB_CONCURRENCY=4 \
  python-web-service:latest
```

## Endpoints

| Method | Path      | Description                    |
|--------|-----------|--------------------------------|
| GET    | `/`       | Basic service information      |
| GET    | `/health` | Health check (liveness/readiness) |

Interactive API documentation is available at `http://localhost:8000/docs` when the service is running.

## Configuration

| Variable           | Default | Description                        |
|--------------------|---------|------------------------------------|
| `PORT`             | `8000`  | Port the server listens on         |
| `WEB_CONCURRENCY`  | `2`     | Number of Gunicorn worker processes |

## Health Check

The image includes a Docker `HEALTHCHECK` that polls `/health` every 30 seconds.

```bash
docker inspect --format='{{.State.Health.Status}}' <container_id>
```
