import numpy as np
import pytest
from fastapi.testclient import TestClient
from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker
from sqlalchemy.pool import StaticPool

from backend.main import app
from backend.db.base import Base
from backend.db.session import get_db

# In-memory shared test database
test_engine = create_engine(
    "sqlite:///:memory:",
    connect_args={"check_same_thread": False},
    poolclass=StaticPool,
)
TestingSessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=test_engine)
Base.metadata.create_all(bind=test_engine)


def override_get_db():
    db = TestingSessionLocal()
    try:
        yield db
    finally:
        db.close()


app.dependency_overrides[get_db] = override_get_db
client = TestClient(app)


def test_e2e_screening_workflow():
    # 1. First Screening with Pre-extracted 512D embeddings
    feature_vector = np.random.randn(512).tolist()
    payload_1 = {
        "patient_id": "patient-sih-001",
        "image_path": "/storage/patient_001_scan_01.jpg",
        "scan_type": "Intra-oral Scan",
        "smoking_history": True,
        "alcohol_consumption": True,
        "betel_quid": True,
        "features": feature_vector,
        "is_mock": False,
    }

    res_1 = client.post("/api/screening/analyze", json=payload_1)
    assert res_1.status_code == 200
    data_1 = res_1.json()

    assert data_1["assessmentId"] is not None
    assert 0.0 <= data_1["finalProbability"] <= 1.0
    assert 0.0 <= data_1["quantumProbability"] <= 1.0
    assert data_1["riskLevel"] in ["LOW RISK", "MODERATE RISK", "HIGH RISK"]
    assert "Notice: This is an AI-assisted screening estimate" in data_1["details"]

    # 2. Second Screening for the same patient
    payload_2 = {
        "patient_id": "patient-sih-001",
        "image_path": "/storage/patient_001_scan_02.jpg",
        "scan_type": "Intra-oral Follow-up",
        "smoking_history": False,
        "alcohol_consumption": False,
        "betel_quid": False,
        "is_mock": False,
    }

    res_2 = client.post("/api/screening/analyze", json=payload_2)
    assert res_2.status_code == 200

    # 3. Retrieve Patient History (must contain 2 chronological records)
    history_res = client.get("/api/patients/patient-sih-001/history")
    assert history_res.status_code == 200
    history = history_res.json()
    assert len(history) == 2
    assert history[0]["assessment"]["type"] in ["Intra-oral Scan", "Intra-oral Follow-up"]
    assert history[0]["result"] is not None

    # 4. Verify FHIR R4 interoperability export
    fhir_res = client.get(f"/api/screening/{data_1['assessmentId']}/fhir")
    assert fhir_res.status_code == 200
    fhir_data = fhir_res.json()
    assert fhir_data["observation"]["resourceType"] == "Observation"
    assert fhir_data["observation"]["subject"]["reference"] == "Patient/patient-sih-001"
    assert fhir_data["risk_assessment"]["resourceType"] == "RiskAssessment"
