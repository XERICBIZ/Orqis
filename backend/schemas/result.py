from datetime import datetime
from typing import Optional
from pydantic import BaseModel, ConfigDict, Field, AliasChoices


class AssessmentResultResponse(BaseModel):
    """Assessment result schema compatible with Group 1 Flutter AssessmentResult model."""
    id: str
    assessmentId: str = Field(
        validation_alias=AliasChoices("screening_id", "assessment_id", "assessmentId"),
        serialization_alias="assessmentId",
    )
    riskLevel: str = Field(
        validation_alias=AliasChoices("risk_level", "riskLevel"),
        serialization_alias="riskLevel",
    )
    details: str

    # Extended metadata fields
    classicalProbability: Optional[float] = Field(
        default=None,
        validation_alias=AliasChoices("classical_probability", "classicalProbability"),
        serialization_alias="classicalProbability",
    )
    quantumProbability: Optional[float] = Field(
        default=None,
        validation_alias=AliasChoices("quantum_probability", "quantumProbability"),
        serialization_alias="quantumProbability",
    )
    finalProbability: Optional[float] = Field(
        default=None,
        validation_alias=AliasChoices("final_probability", "finalProbability"),
        serialization_alias="finalProbability",
    )
    threshold: Optional[float] = 0.50
    classification: Optional[str] = None
    modelVersion: Optional[str] = Field(
        default="v1.0.0-qml",
        validation_alias=AliasChoices("model_version", "modelVersion"),
        serialization_alias="modelVersion",
    )
    quantumQubits: Optional[int] = Field(
        default=8,
        validation_alias=AliasChoices("quantum_qubits", "quantumQubits"),
        serialization_alias="quantumQubits",
    )
    quantumShots: Optional[int] = Field(
        default=1024,
        validation_alias=AliasChoices("quantum_shots", "quantumShots"),
        serialization_alias="quantumShots",
    )
    executionTimeMs: Optional[float] = Field(
        default=None,
        validation_alias=AliasChoices("execution_time_ms", "executionTimeMs"),
        serialization_alias="executionTimeMs",
    )
    isMock: bool = Field(
        default=False,
        validation_alias=AliasChoices("is_mock", "isMock"),
        serialization_alias="isMock",
    )
    createdAt: Optional[datetime] = Field(
        default=None,
        validation_alias=AliasChoices("created_at", "createdAt"),
        serialization_alias="createdAt",
    )

    model_config = ConfigDict(
        from_attributes=True,
        populate_by_name=True,
    )
