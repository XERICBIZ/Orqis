import time
from typing import List, Optional, Tuple, Dict, Any
from sqlalchemy.orm import Session

from backend.core.config import settings
from backend.models.screening import Screening
from backend.models.result import ScreeningResult
from backend.schemas.screening import ScreeningCreate, HistoryEntryResponse, AssessmentResponse
from backend.schemas.result import AssessmentResultResponse
from backend.schemas.fhir import FHIRObservation, FHIRRiskAssessment, FHIRCodeableConcept, FHIRCoding
from backend.db import crud
from backend.services.classical_ml_service import ClassicalMLService
from quantum_ml.vqc_classifier import VariationalQuantumClassifier
from quantum_ml.calibration import ProbabilityCalibrator


class ScreeningService:
    """
    Unified screening orchestration service.
    Coordinates Classical ML feature extraction, Qiskit VQC inference,
    risk calibration, database persistence, and FHIR interoperability.
    """

    def __init__(self):
        self.classical_service = ClassicalMLService()
        self.quantum_classifier = VariationalQuantumClassifier(
            num_qubits=settings.QUANTUM_QUBITS,
            shots=settings.QUANTUM_SHOTS,
            backend_name=settings.QUANTUM_BACKEND,
        )
        self.calibrator = ProbabilityCalibrator(threshold=settings.SCREENING_THRESHOLD)

    def analyze_screening(
        self,
        db: Session,
        screening_in: ScreeningCreate,
        actor_id: str = "system",
    ) -> AssessmentResultResponse:
        """
        Execute the end-to-end screening analysis pipeline.
        """
        start_time = time.time()

        # 1. Get or create pseudonymous patient record
        patient = crud.get_or_create_patient(db, patient_id=screening_in.patient_id)

        # 2. Persist screening session record
        screening = crud.create_screening(db, screening_in, patient)

        # 3. Extract classical features and baseline probability
        if screening_in.features and len(screening_in.features) > 0:
            features = screening_in.features
            classical_prob = 0.50
        else:
            features, classical_prob = self.classical_service.extract_features(
                image_path=screening_in.image_path,
                smoking=screening_in.smoking_history,
                alcohol=screening_in.alcohol_consumption,
                betel_quid=screening_in.betel_quid,
            )

        # 4. Execute Quantum ML VQC on Qiskit Aer
        quantum_prob, q_meta = self.quantum_classifier.predict_probability(features)

        # 5. Multimodal fusion and probability calibration
        final_prob = self.calibrator.fuse_probabilities(
            quantum_prob=quantum_prob,
            classical_prob=classical_prob,
        )

        # 6. Risk categorization and clinical details
        risk_level, classification, details = self.calibrator.categorize_risk(
            probability=final_prob,
            is_mock=screening_in.is_mock,
        )

        elapsed_ms = (time.time() - start_time) * 1000.0

        # 7. Persist result and audit log
        result = crud.create_screening_result(
            db=db,
            screening=screening,
            risk_level=risk_level,
            details=details,
            classical_prob=classical_prob,
            quantum_prob=quantum_prob,
            final_prob=final_prob,
            threshold=settings.SCREENING_THRESHOLD,
            classification=classification,
            model_version="v1.0.0-qml",
            quantum_qubits=settings.QUANTUM_QUBITS,
            quantum_shots=settings.QUANTUM_SHOTS,
            execution_time_ms=elapsed_ms,
            is_mock=screening_in.is_mock,
        )

        crud.create_audit_log(
            db=db,
            action="SCREENING_ANALYZE",
            entity_type="screening",
            entity_id=screening.id,
            actor_id=actor_id,
            details=f"Calculated risk: {final_prob:.4f}, risk level: {risk_level}",
        )

        return AssessmentResultResponse.model_validate(result)

    def get_patient_history(self, db: Session, patient_id: str) -> List[HistoryEntryResponse]:
        """
        Retrieve screening history for a patient matching Group 1 Flutter structure.
        """
        screenings = crud.get_patient_screenings(db, patient_id)
        history_entries = []

        for s in screenings:
            res = crud.get_screening_result(db, s.id)
            res_schema = AssessmentResultResponse.model_validate(res) if res else None
            assessment_schema = AssessmentResponse.model_validate(s)
            
            history_entries.append(
                HistoryEntryResponse(
                    assessment=assessment_schema,
                    result=res_schema,
                )
            )

        return history_entries

    def build_fhir_resources(self, db: Session, screening_id: str) -> Optional[Dict[str, Any]]:
        """
        Generate HL7 FHIR R4 Observation and RiskAssessment resources for a screening.
        """
        screening = crud.get_screening(db, screening_id)
        if not screening:
            return None

        result = crud.get_screening_result(db, screening_id)
        if not result:
            return None

        # 1. FHIR Observation
        observation = FHIRObservation(
            id=f"obs-{screening.id}",
            subject={"reference": f"Patient/{screening.patient_id}"},
            effectiveDateTime=screening.created_at.isoformat(),
            valueQuantity={
                "value": round(result.final_probability, 4),
                "unit": "probability",
                "system": "http://unitsofmeasure.org",
                "code": "1",
            },
            interpretation=[
                FHIRCodeableConcept(
                    coding=[
                        FHIRCoding(
                            code="POS" if result.classification == "screening_positive" else "NEG",
                            display="Positive" if result.classification == "screening_positive" else "Negative",
                        )
                    ],
                    text=result.risk_level,
                )
            ],
            note=[{"text": result.details}],
        )

        # 2. FHIR RiskAssessment
        risk_assessment = FHIRRiskAssessment(
            id=f"risk-{screening.id}",
            subject={"reference": f"Patient/{screening.patient_id}"},
            occurrenceDateTime=result.created_at.isoformat(),
            basis=[{"reference": f"Observation/obs-{screening.id}"}],
            prediction=[
                {
                    "outcome": {
                        "text": "Oral Cavity Malignant / Premalignant Lesion Risk",
                        "coding": [
                            {
                                "system": "http://snomed.info/sct",
                                "code": "363349007",
                                "display": "Malignant tumor of oral cavity",
                            }
                        ],
                    },
                    "probabilityDecimal": round(result.final_probability, 4),
                    "qualitativeRisk": {
                        "text": result.risk_level,
                    },
                }
            ],
            note=[{"text": "AI-assisted screening risk estimate only. Histopathological confirmation required."}],
        )

        return {
            "observation": observation.model_dump(),
            "risk_assessment": risk_assessment.model_dump(),
        }
