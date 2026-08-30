from typing import Optional
from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    """Application settings loaded from environment variables or defaults."""

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )

    # App
    APP_NAME: str = "CareScan Hybrid QML Backend"
    APP_VERSION: str = "1.0.0"
    APP_ENV: str = "development"
    API_HOST: str = "0.0.0.0"
    API_PORT: int = 8000
    DEBUG: bool = False

    # Security
    SECRET_KEY: str = "insecure-default-key-for-dev-only-replace-in-prod"
    ALGORITHM: str = "HS256"
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 60

    # Database: Default SQLite for local standalone development, PostgreSQL supported
    DATABASE_URL: str = "sqlite:///./carescan.db"

    # Quantum ML Configuration
    QUANTUM_BACKEND: str = "aer_simulator"  # "aer_simulator" | "ibm_quantum"
    QUANTUM_QUBITS: int = 8  # Options: 8, 10, 12, 16
    QUANTUM_SHOTS: int = 1024
    
    # IBM Quantum (Optional — never required for local dev/tests)
    IBMQ_API_KEY: Optional[str] = None
    IBMQ_BACKEND_NAME: str = "ibm_kingston"

    # Default Clinical Screening Threshold
    SCREENING_THRESHOLD: float = 0.50


settings = Settings()
