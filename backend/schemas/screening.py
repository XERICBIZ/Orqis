from datetime import datetime
from typing import Optional, List
from pydantic import BaseModel, ConfigDict, Field, AliasChoices
from backend.schemas.result import AssessmentResultResponse


class ScreeningCreate(BaseModel):
    """Payload for submitting a screening image or features for analysis."""
    patient_id: Optional[str] = Field(default=None, description="Optional UUID v4 for the patient")
    image_path: str = Field(description="Local or remote path to the image")
    scan_type: str = Field(default="Intra-oral Scan", description="Type of scan")
    
    # Clinical risk factors
    smoking_history: bool = Field(default=False)
    alcohol_consumption: bool = Field(default=False)
    betel_quid: bool = Field(default=False)
    
    # Optional raw/pre-extracted features (e.g. 512D or 1024D vector from Group 2)
    features: Optional[List[float]] = None
    
    # Mode flags
    is_mock: bool = Field(default=False, description="Flag explicitly marking test data")


class AssessmentResponse(BaseModel):
    """Assessment schema matching Group 1 Flutter Assessment model."""
    id: str
    imagePath: str = Field(
        validation_alias=AliasChoices("image_path", "imagePath"),
        serialization_alias="imagePath",
    )
    timestamp: datetime = Field(
        validation_alias=AliasChoices("created_at", "timestamp"),
        serialization_alias="timestamp",
    )
    type: str = Field(
        validation_alias=AliasChoices("scan_type", "type"),
        serialization_alias="type",
    )

    model_config = ConfigDict(
        from_attributes=True,
        populate_by_name=True,
    )


class HistoryEntryResponse(BaseModel):
    """History entry schema matching Group 1 Flutter HistoryEntry model."""
    assessment: AssessmentResponse
    result: Optional[AssessmentResultResponse] = None

    model_config = ConfigDict(
        from_attributes=True,
        populate_by_name=True,
    )
