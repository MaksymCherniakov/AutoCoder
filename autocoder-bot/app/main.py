from fastapi import FastAPI

app = FastAPI(title="Python Web Service", version="0.1.0")


@app.get("/health", tags=["monitoring"])
def health() -> dict:
    """Liveness and readiness probe endpoint."""
    return {"status": "ok"}


@app.get("/", tags=["root"])
def root() -> dict:
    """Basic service information."""
    return {"service": "python-web-service", "version": "0.1.0"}
