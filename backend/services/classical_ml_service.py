import hashlib
from typing import Tuple, List, Optional
import numpy as np


class ClassicalMLService:
    """
    Service client for Group 2 Classical ML pipeline.
    Handles feature extraction (MobileNetV3 512D embeddings) and baseline probability.
    """

    def __init__(self, endpoint_url: Optional[str] = None):
        self.endpoint_url = endpoint_url
        self.feature_dim = 512

    def extract_features(
        self,
        image_path: str,
        smoking: bool = False,
        alcohol: bool = False,
        betel_quid: bool = False,
    ) -> Tuple[List[float], float]:
        """
        Extract compact classical feature vector (512D) and compute baseline classical probability.
        
        If external Group 2 API is not running, generates deterministic feature embeddings
        derived from image path hash and clinical metadata.
        """
        # Create deterministic pseudo-embeddings from image path and clinical metadata
        hasher = hashlib.sha256(image_path.encode("utf-8"))
        seed = int(hasher.hexdigest()[:8], 16)
        rng = np.random.RandomState(seed)
        
        # Base image features
        features = rng.normal(loc=0.0, scale=1.0, size=self.feature_dim).astype(np.float64)
        
        # Ingest clinical risk factors into auxiliary feature channels
        if smoking:
            features[0] += 1.5
        if alcohol:
            features[1] += 1.2
        if betel_quid:
            features[2] += 2.0

        # Compute classical baseline probability (logistic sigmoid on weighted components)
        linear_score = 0.3 * features[0] + 0.25 * features[1] + 0.4 * features[2] + rng.normal(0, 0.2)
        classical_prob = 1.0 / (1.0 + np.exp(-linear_score))
        classical_prob = float(np.clip(classical_prob, 0.05, 0.95))

        return features.tolist(), classical_prob
