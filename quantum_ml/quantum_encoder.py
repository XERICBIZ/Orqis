from typing import Optional, Union, List
import numpy as np
from sklearn.decomposition import PCA
from qiskit import QuantumCircuit


class QuantumEncoder:
    """
    Quantum feature encoder implementing compact dimensionality reduction
    and amplitude encoding into an n-qubit Hilbert space of dimension D = 2^n.
    
    Supports n in {8, 10, 12, 16} corresponding to D in {256, 1024, 4096, 65536}.
    """

    def __init__(self, num_qubits: int = 8, use_pca: bool = True):
        self.num_qubits = num_qubits
        self.dim = 2 ** num_qubits
        self.use_pca = use_pca
        self.pca: Optional[PCA] = None

    def fit_pca(self, x_train: np.ndarray) -> "QuantumEncoder":
        """
        Fit PCA model on training feature embeddings to avoid data leakage.
        Reduces input dimension d to target Hilbert space dimension D.
        """
        if x_train.shape[1] > self.dim:
            self.pca = PCA(n_components=self.dim)
            self.pca.fit(x_train)
        return self

    def normalize(self, vector: np.ndarray) -> np.ndarray:
        """
        Perform L2 normalization on state vector to satisfy amplitude encoding condition:
        sum_i |c_i|^2 = 1.
        """
        norm = np.linalg.norm(vector)
        if norm == 0 or np.isnan(norm):
            # Fallback to uniform superposition amplitudes if all zeros
            uniform = np.ones(self.dim) / np.sqrt(self.dim)
            return uniform
        return vector / norm

    def transform(self, features: Union[np.ndarray, List[float]]) -> np.ndarray:
        """
        Transform arbitrary classical feature vector into a normalized
        amplitude encoding state vector of length D = 2^n.
        """
        x = np.asarray(features, dtype=np.float64).flatten()
        
        # Apply PCA reduction if fitted
        if self.pca is not None and len(x) == self.pca.n_features_in_:
            x = self.pca.transform(x.reshape(1, -1)).flatten()

        # Zero-pad or truncate to exact Hilbert space dimension D
        if len(x) < self.dim:
            x_padded = np.zeros(self.dim, dtype=np.float64)
            x_padded[: len(x)] = x
            x = x_padded
        elif len(x) > self.dim:
            x = x[: self.dim]

        return self.normalize(x)

    def prepare_circuit(self, features: Union[np.ndarray, List[float]]) -> QuantumCircuit:
        """
        Construct a Qiskit QuantumCircuit initialized with the amplitude-encoded state.
        """
        state_vector = self.transform(features)
        qc = QuantumCircuit(self.num_qubits, name="AmplitudeEncoding")
        qc.initialize(state_vector, list(range(self.num_qubits)))
        return qc
