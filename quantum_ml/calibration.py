from typing import List, Tuple, Optional
import numpy as np


class ProbabilityCalibrator:
    """
    Probability calibration and multimodal fusion for oral cancer screening.
    Combines classical ML features/predictions with Quantum VQC predictions
    and maps scores to risk categories and clinical disclaimers.
    """

    def __init__(self, threshold: float = 0.50, quantum_weight: float = 0.50):
        self.threshold = threshold
        self.quantum_weight = quantum_weight

    def fuse_probabilities(
        self,
        quantum_prob: float,
        classical_prob: Optional[float] = None,
    ) -> float:
        """
        Combine Quantum VQC probability and Classical ML probability.
        """
        if classical_prob is None:
            return float(np.clip(quantum_prob, 0.0, 1.0))
        
        final_prob = (self.quantum_weight * quantum_prob) + ((1.0 - self.quantum_weight) * classical_prob)
        return float(np.clip(final_prob, 0.0, 1.0))

    def evaluate_brier_score(self, y_true: List[int], y_prob: List[float]) -> float:
        """
        Compute Brier calibration score: (1/M) * sum((p_m - y_m)^2).
        Lower is better (0.0 is perfect calibration).
        """
        y_t = np.asarray(y_true, dtype=np.float64)
        y_p = np.asarray(y_prob, dtype=np.float64)
        return float(np.mean((y_p - y_t) ** 2))

    def categorize_risk(
        self,
        probability: float,
        is_mock: bool = False,
    ) -> Tuple[str, str, str]:
        """
        Map probability score to risk level, classification, and clinical details text.
        
        Returns:
            (risk_level, classification, details)
        """
        if is_mock:
            if probability >= self.threshold:
                risk_level = "MOCK HIGH RISK"
                classification = "screening_positive"
                details = (
                    "TEST DATA: AI-assisted screening risk estimate is elevated. "
                    "This is a simulated screening result for software testing only."
                )
            else:
                risk_level = "MOCK LOW RISK"
                classification = "screening_negative"
                details = (
                    "TEST DATA: AI-assisted screening risk estimate is low. "
                    "This is a simulated screening result for software testing only."
                )
            return risk_level, classification, details

        # Real inference mode
        if probability >= 0.70:
            risk_level = "HIGH RISK"
            classification = "screening_positive"
            details = (
                f"AI-assisted screening risk score: {probability:.1%}. "
                "Preliminary risk estimate exceeds the screening threshold. "
                "Notice: This is an AI-assisted screening estimate, not a definitive clinical diagnosis. "
                "Professional clinical evaluation is recommended."
            )
        elif probability >= self.threshold:
            risk_level = "MODERATE RISK"
            classification = "screening_positive"
            details = (
                f"AI-assisted screening risk score: {probability:.1%}. "
                "Preliminary risk estimate is borderline/moderate. "
                "Notice: This is an AI-assisted screening estimate, not a definitive clinical diagnosis."
            )
        else:
            risk_level = "LOW RISK"
            classification = "screening_negative"
            details = (
                f"AI-assisted screening risk score: {probability:.1%}. "
                "Preliminary risk estimate is below the screening threshold. "
                "Notice: This is an AI-assisted screening estimate, not a definitive clinical diagnosis."
            )

        return risk_level, classification, details
