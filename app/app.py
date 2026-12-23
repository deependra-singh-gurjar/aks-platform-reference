import logging
import os
from datetime import UTC, datetime

from fastapi import FastAPI

logging.basicConfig(
    level=os.getenv("LOG_LEVEL", "INFO"),
    format="%(asctime)s %(levelname)s %(name)s %(message)s",
)
logger = logging.getLogger("platform-api")

app = FastAPI(
    title="AKS Platform Reference API",
    description="Small workload used to demonstrate production-oriented AKS controls.",
    version="1.0.0",
)


@app.get("/")
def root() -> dict[str, str]:
    return {
        "service": "platform-api",
        "message": "AKS platform reference workload",
        "timestamp": datetime.now(UTC).isoformat(),
    }


@app.get("/health/live")
def liveness() -> dict[str, str]:
    return {"status": "alive"}


@app.get("/health/ready")
def readiness() -> dict[str, str]:
    return {"status": "ready"}

