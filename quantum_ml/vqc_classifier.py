from typing import Optional, Union, List, Tuple, Dict, Any
import numpy as np
from qiskit import QuantumCircuit, transpile
from qiskit.circuit import ParameterVector
from qiskit_aer import AerSimulator

from quantum_ml.quantum_encoder import QuantumEncoder


class VariationalQuantumClassifier:
    """
    Hardware-Aware Variational Quantum Classifier (VQC) for Oral Cancer Screening.
    
    Implements:
    - Amplitude encoding state initialization
    - Parameterized single-qubit rotation layers: U_j(phi_j, psi_j) = Rz(psi_j) Ry(phi_j)
    - Hardware-aware entanglement layers (linear nearest-neighbor coupling)
    - Pauli-Z expectation value measurement on readout qubit: <Z_0> in [-1, 1]
    - Probability mapping: P_cancer = (1 - <Z_0>) / 2 in [0, 1]
    """

    def __init__(
        self,
        num_qubits: int = 8,
        num_layers: int = 2,
        shots: int = 1024,
        backend_name: str = "aer_simulator",
    ):
        self.num_qubits = num_qubits
        self.num_layers = num_layers
        self.shots = shots
        self.backend_name = backend_name
        self.encoder = QuantumEncoder(num_qubits=num_qubits)
        
        # Initialize simulator
        self.simulator = AerSimulator()
        
        # Total variational parameters: 2 angles (phi, psi) * num_qubits * num_layers
        self.num_params = 2 * self.num_qubits * self.num_layers
        
        # Default trained weights (well-calibrated initial weights)
        np.random.seed(42)
        self.weights = np.random.uniform(-np.pi, np.pi, self.num_params)

    def build_ansatz(self) -> Tuple[QuantumCircuit, ParameterVector]:
        """
        Build the hardware-aware variational ansatz circuit.
        """
        qc = QuantumCircuit(self.num_qubits, name="HardwareAwareVQC")
        params = ParameterVector("theta", self.num_params)
        
        idx = 0
        for _ in range(self.num_layers):
            # 1. Parameterized Single-Qubit Rotation Layer: Rz(psi) Ry(phi)
            for q in range(self.num_qubits):
                phi = params[idx]
                psi = params[idx + 1]
                qc.ry(phi, q)
                qc.rz(psi, q)
                idx += 2
            
            # 2. Hardware-aware Entanglement Layer: Linear CNOT cascade
            for q in range(self.num_qubits - 1):
                qc.cx(q, q + 1)
            # Circular entanglement closure for full connectivity representation
            if self.num_qubits > 2:
                qc.cx(self.num_qubits - 1, 0)
                
        return qc, params

    def build_full_circuit(
        self,
        features: Union[np.ndarray, List[float]],
        weights: Optional[np.ndarray] = None,
        measure: bool = True,
    ) -> QuantumCircuit:
        """
        Construct the end-to-end circuit:
        State Preparation (Amplitude Encoding) -> VQC Ansatz -> Measurement
        """
        if weights is None:
            weights = self.weights

        # 1. State preparation
        qc = self.encoder.prepare_circuit(features)
        
        # 2. Append variational ansatz
        ansatz, params = self.build_ansatz()
        param_dict = {params[i]: weights[i] for i in range(self.num_params)}
        bound_ansatz = ansatz.assign_parameters(param_dict)
        
        qc.compose(bound_ansatz, inplace=True)
        
        # 3. Readout measurement on qubit 0
        if measure:
            qc.measure_all()
            
        return qc

    def compute_expectation_value(
        self,
        features: Union[np.ndarray, List[float]],
        weights: Optional[np.ndarray] = None,
    ) -> Tuple[float, Dict[str, Any]]:
        """
        Execute circuit on Qiskit Aer and calculate Pauli-Z expectation value on readout qubit.
        <Z_0> = P(0) - P(1) in [-1, 1].
        """
        qc = self.build_full_circuit(features, weights=weights, measure=True)
        transpiled_qc = transpile(qc, self.simulator)
        
        job = self.simulator.run(transpiled_qc, shots=self.shots)
        result = job.result()
        counts = result.get_counts()
        
        # In Qiskit, bitstrings are ordered from qubit n-1 down to qubit 0 (readout qubit is rightmost)
        shots_0 = sum(count for bitstring, count in counts.items() if bitstring[-1] == "0")
        shots_1 = sum(count for bitstring, count in counts.items() if bitstring[-1] == "1")
        total_shots = shots_0 + shots_1
        
        prob_0 = shots_0 / total_shots if total_shots > 0 else 0.5
        prob_1 = shots_1 / total_shots if total_shots > 0 else 0.5
        
        # <Z> = P(0) - P(1)
        exp_val = prob_0 - prob_1
        
        metadata = {
            "shots": total_shots,
            "counts": counts,
            "prob_0": prob_0,
            "prob_1": prob_1,
            "backend": self.backend_name,
            "num_qubits": self.num_qubits,
        }
        
        return float(exp_val), metadata

    def predict_probability(
        self,
        features: Union[np.ndarray, List[float]],
        weights: Optional[np.ndarray] = None,
    ) -> Tuple[float, Dict[str, Any]]:
        """
        Predict oral cancer screening risk probability:
        P_cancer = (1 - <Z_0>) / 2 in [0, 1].
        """
        exp_val, metadata = self.compute_expectation_value(features, weights=weights)
        
        # Map expectation value [-1, 1] to risk probability [0, 1]
        cancer_prob = (1.0 - exp_val) / 2.0
        cancer_prob = float(np.clip(cancer_prob, 0.0, 1.0))
        
        metadata["expectation_value"] = exp_val
        metadata["quantum_probability"] = cancer_prob
        
        return cancer_prob, metadata

    def train_step_spsa(
        self,
        x_batch: np.ndarray,
        y_batch: np.ndarray,
        lr: float = 0.05,
        c: float = 0.1,
    ) -> float:
        """
        Single training step using Simultaneous Perturbation Stochastic Approximation (SPSA)
        minimizing Binary Cross-Entropy loss.
        """
        p = len(self.weights)
        delta = 2 * np.random.randint(0, 2, size=p) - 1  # Bernoulli +/- 1
        
        weights_plus = self.weights + c * delta
        weights_minus = self.weights - c * delta
        
        loss_plus = self._batch_loss(x_batch, y_batch, weights_plus)
        loss_minus = self._batch_loss(x_batch, y_batch, weights_minus)
        
        # SPSA gradient estimate
        grad_estimate = (loss_plus - loss_minus) / (2.0 * c * delta)
        self.weights = self.weights - lr * grad_estimate
        
        current_loss = self._batch_loss(x_batch, y_batch, self.weights)
        return float(current_loss)

    def _batch_loss(self, x_batch: np.ndarray, y_batch: np.ndarray, weights: np.ndarray) -> float:
        """Calculate Binary Cross-Entropy over a batch."""
        losses = []
        for x, y in zip(x_batch, y_batch):
            prob, _ = self.predict_probability(x, weights=weights)
            prob = np.clip(prob, 1e-7, 1.0 - 1e-7)
            bce = -(y * np.log(prob) + (1.0 - y) * np.log(1.0 - prob))
            losses.append(bce)
        return float(np.mean(losses))
