import uuid
from datetime import datetime, timezone
from typing import Optional
from sqlalchemy import String, Boolean, DateTime, Float, Integer, Text, ForeignKey
from sqlalchemy.orm import Mapped, mapped_column, relationship
from backend.db.base import Base


class ScreeningResult(Base):
    """Inference and risk classification result for a screening."""
    __tablename__ = "screening_results"

    id: Mapped[str] = mapped_column(
        String(36),
        primary_key=True,
        default=lambda: str(uuid.uuid4()),
    )
    screening_id: Mapped[str] = mapped_column(
        String(36),
        ForeignKey("screenings.id", ondelete="CASCADE"),
        unique=True,
        nullable=False,
    )
    risk_level: Mapped[str] = mapped_column(String(64), nullable=False)
    details: Mapped[str] = mapped_column(Text, nullable=False)
    
    classical_probability: Mapped[Optional[float]] = mapped_column(Float, nullable=True)
    quantum_probability: Mapped[Optional[float]] = mapped_column(Float, nullable=True)
    final_probability: Mapped[float] = mapped_column(Float, nullable=False)
    threshold: Mapped[float] = mapped_column(Float, default=0.50, nullable=False)
    classification: Mapped[str] = mapped_column(String(64), nullable=False)
    model_version: Mapped[str] = mapped_column(String(32), default="v1.0.0-qml", nullable=False)
    
    quantum_qubits: Mapped[int] = mapped_column(Integer, default=8)
    quantum_shots: Mapped[int] = mapped_column(Integer, default=1024)
    execution_time_ms: Mapped[Optional[float]] = mapped_column(Float, nullable=True)
    is_mock: Mapped[bool] = mapped_column(Boolean, default=False, nullable=False)

    created_at: Mapped[datetime] = mapped_column(
        DateTime(timezone=True),
        default=lambda: datetime.now(timezone.utc),
        nullable=False,
    )

    # Relationships
    screening: Mapped["Screening"] = relationship("Screening", back_populates="result")
