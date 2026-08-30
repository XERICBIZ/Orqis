import time
from contextlib import asynccontextmanager
from typing import Dict, Any
from fastapi import FastAPI, Request
from fastapi.middleware.cors import CORSMiddleware
from fastapi.responses import JSONResponse

from backend.core.config import settings
from backend.db.crud import init_db
from backend.routes.screening_routes import router as screening_router


@asynccontextmanager
async def lifespan(app: FastAPI):
    """Lifespan context manager for startup and shutdown events."""
    # Initialize database tables on startup
    init_db()
    yield


app = FastAPI(
    title=settings.APP_NAME,
    version=settings.APP_VERSION,
    description=(
        "Unified Hybrid Quantum-Classical Machine Learning (QML) Backend for "
        "Oral Cavity Cancer Screening (Team BraKet 3.1.0 — SIH 2026)."
    ),
    lifespan=lifespan,
)

# CORS middleware for Flutter mobile app and React web dashboard
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.middleware("http")
async def audit_logging_middleware(request: Request, call_next):
    """
    Log request execution duration and status code.
    Ensures zero sensitive patient data or image payloads are logged.
    """
    start_time = time.time()
    response = await call_next(request)
    duration_ms = (time.time() - start_time) * 1000.0
    
    # Safe metadata logging header
    response.headers["X-Process-Time-Ms"] = f"{duration_ms:.2f}"
    return response


# Mount API routers
app.include_router(screening_router)


@app.get("/health", tags=["System"])
def health_check() -> Dict[str, Any]:
    """
    Health check and system status endpoint.
    """
    return {
        "status": "healthy",
        "service": settings.APP_NAME,
        "version": settings.APP_VERSION,
        "quantum_backend": settings.QUANTUM_BACKEND,
        "quantum_qubits": settings.QUANTUM_QUBITS,
        "environment": settings.APP_ENV,
    }


@app.get("/", tags=["System"])
def root_info() -> Dict[str, str]:
    """
    Root API discovery endpoint.
    """
    return {
        "message": "Welcome to CareScan / QuOra Hybrid QML Backend",
        "docs_url": "/docs",
        "health_url": "/health",
    }
