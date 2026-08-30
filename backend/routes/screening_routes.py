import os
import uuid
import shutil
from typing import List, Optional, Dict, Any
from fastapi import APIRouter, Depends, HTTPException, UploadFile, File, Form, status
from sqlalchemy.orm import Session

from backend.db.session import get_db
from backend.schemas.screening import ScreeningCreate, HistoryEntryResponse, AssessmentResponse
from backend.schemas.result import AssessmentResultResponse
from backend.services.screening_service import ScreeningService
from backend.db import crud

router = APIRouter(prefix="/api", tags=["Screening"])
screening_service = ScreeningService()

# Storage directory for uploads
UPLOAD_DIR = os.path.join(os.getcwd(), "uploads")
os.makedirs(UPLOAD_DIR, exist_ok=True)


@router.post("/screening/upload", status_code=status.HTTP_201_CREATED)
async def upload_screening_image(
    file: UploadFile = File(...),
    patient_id: Optional[str] = Form(None),
) -> Dict[str, str]:
    """
    Upload an intra-oral image for screening.
    Saves file to local upload directory and returns image path.
    """
    file_ext = os.path.splitext(file.filename)[1] or ".jpg"
    safe_filename = f"{uuid.uuid4()}{file_ext}"
    dest_path = os.path.join(UPLOAD_DIR, safe_filename)

    with open(dest_path, "wb") as buffer:
        shutil.copyfileobj(file.file, buffer)

    return {
        "status": "uploaded",
        "image_path": dest_path,
        "patient_id": patient_id or str(uuid.uuid4()),
    }


@router.post("/screening/analyze", response_model=AssessmentResultResponse)
def analyze_screening(
    payload: ScreeningCreate,
    db: Session = Depends(get_db),
) -> AssessmentResultResponse:
    """
    Unified end-to-end oral cancer screening analysis endpoint.
    Orchestrates Classical ML feature extraction, Qiskit Aer VQC execution,
    probability calibration, and result persistence.
    """
    try:
        result = screening_service.analyze_screening(
            db=db,
            screening_in=payload,
        )
        return result
    except Exception as e:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Screening analysis failed: {str(e)}",
        )


@router.get("/screening/{screening_id}", response_model=AssessmentResponse)
def get_screening(
    screening_id: str,
    db: Session = Depends(get_db),
) -> AssessmentResponse:
    """
    Retrieve screening session metadata by ID.
    """
    screening = crud.get_screening(db, screening_id)
    if not screening:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Screening session '{screening_id}' not found",
        )
    return AssessmentResponse.model_validate(screening)


@router.get("/results/{screening_id}", response_model=AssessmentResultResponse)
def get_screening_result(
    screening_id: str,
    db: Session = Depends(get_db),
) -> AssessmentResultResponse:
    """
    Retrieve screening assessment results by screening ID.
    """
    result = crud.get_screening_result(db, screening_id)
    if not result:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"Result for screening '{screening_id}' not found",
        )
    return AssessmentResultResponse.model_validate(result)


@router.get("/patients/{patient_id}/history", response_model=List[HistoryEntryResponse])
def get_patient_history(
    patient_id: str,
    db: Session = Depends(get_db),
) -> List[HistoryEntryResponse]:
    """
    Retrieve chronological screening history for a specific patient.
    """
    history = screening_service.get_patient_history(db, patient_id)
    return history


@router.get("/screening/{screening_id}/fhir")
def get_fhir_screening_report(
    screening_id: str,
    db: Session = Depends(get_db),
) -> Dict[str, Any]:
    """
    Export screening result as interoperable HL7 FHIR R4 resources.
    """
    fhir_data = screening_service.build_fhir_resources(db, screening_id)
    if not fhir_data:
        raise HTTPException(
            status_code=status.HTTP_404_NOT_FOUND,
            detail=f"FHIR resource for screening '{screening_id}' not found",
        )
    return fhir_data
