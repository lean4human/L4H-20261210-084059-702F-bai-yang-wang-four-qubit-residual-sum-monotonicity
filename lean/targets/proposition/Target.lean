import Mathlib

open Matrix Polynomial
open scoped BigOperators Matrix

abbrev BaiResidual.Outside {N : ℕ} (A : Finset (Fin N)) : Type :=
  {i : Fin N // i ∉ A}

def BaiResidual.join {N : ℕ} (A : Finset (Fin N)) (x : A → Fin 2)
    (z : BaiResidual.Outside A → Fin 2) : Fin N → Fin 2 :=
  (Equiv.piEquivPiSubtypeProd (· ∈ A) (fun _ => Fin 2)).symm (x, z)

noncomputable def BaiResidual.partialTraceRight {A B : Type*} [Fintype B]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix A A ℂ :=
  fun a c => ∑ b, joint (a, b) (c, b)

/-- The reduced density matrix on the qubits indexed by A. -/
noncomputable def BaiResidual.reducedState {N : ℕ} (A : Finset (Fin N)) (ψ : (Fin N → Fin 2) → ℂ) :
    Matrix (A → Fin 2) (A → Fin 2) ℂ :=
  BaiResidual.partialTraceRight (Matrix.of fun p q : (A → Fin 2) × (BaiResidual.Outside A → Fin 2) =>
    ψ (BaiResidual.join A p.1 p.2) * star (ψ (BaiResidual.join A q.1 q.2)))

def BaiResidual.qubitX : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]

def BaiResidual.qubitZ : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

def BaiResidual.sigmaYTensor {N : ℕ} (A : Finset (Fin N)) : Matrix (A → Fin 2) (A → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ i, (Complex.I • (BaiResidual.qubitX * BaiResidual.qubitZ)) (x i) (y i)

def BaiResidual.timeReversed {N : ℕ} (A : Finset (Fin N)) (ρ : Matrix (A → Fin 2) (A → Fin 2) ℂ) :
    Matrix (A → Fin 2) (A → Fin 2) ℂ :=
  BaiResidual.sigmaYTensor A * ρ.map star * BaiResidual.sigmaYTensor A

def BaiResidual.tensorOp {n : ℕ} (M : Fin n → Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  Matrix.of fun x y => ∏ i, M i (x i) (y i)

noncomputable def BaiResidual.localOp {n : ℕ} (j : Fin n) (A : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin n → Fin 2) (Fin n → Fin 2) ℂ :=
  BaiResidual.tensorOp (Function.update (fun _ : Fin n => (1 : Matrix (Fin 2) (Fin 2) ℂ)) j A)

/-- Twice one minus the purity of the single-qubit reduction. -/
noncomputable def BaiResidual.linearEntropy (k : Fin 4) (ψ : (Fin 4 → Fin 2) → ℂ) : ℝ :=
  2 * (1 - (trace (BaiResidual.reducedState {k} ψ * BaiResidual.reducedState {k} ψ)).re)

/-- Wootters concurrence of the reduction to a pair of distinct qubits. -/
noncomputable def BaiResidual.concurrence (p q : Fin 4) (ψ : (Fin 4 → Fin 2) → ℂ) : ℝ :=
  let l := ((BaiResidual.reducedState {p, q} ψ *
    BaiResidual.timeReversed {p, q} (BaiResidual.reducedState {p, q} ψ)).charpoly.roots.map
      Complex.re).sort (· ≥ ·)
  max (Real.sqrt (l.getD 0 0) - Real.sqrt (l.getD 1 0) - Real.sqrt (l.getD 2 0) -
    Real.sqrt (l.getD 3 0)) 0

/-- Equation (7) sums the four linear entropies and subtracts twice the six squared concurrences. -/
noncomputable def BaiResidual.residualSum (ψ : (Fin 4 → Fin 2) → ℂ) : ℝ :=
  ∑ k, BaiResidual.linearEntropy k ψ -
    2 * ∑ p, ∑ q, if p < q then BaiResidual.concurrence p q ψ ^ 2 else 0

/-- The average residual sum after a complete instrument on qubit A is at most its initial value. -/
def wishpool_target_prop : Prop :=
  ∀ ψ : (Fin 4 → Fin 2) → ℂ, ∑ w, ‖ψ w‖ ^ 2 = 1 →
    ∀ (n : ℕ) (K : Fin n → Matrix (Fin 2) (Fin 2) ℂ), ∑ j, (K j)ᴴ * K j = 1 →
      ∑ j, (if ∑ w, ‖(BaiResidual.localOp (0 : Fin 4) (K j) *ᵥ ψ) w‖ ^ 2 = 0 then 0 else
        (∑ w, ‖(BaiResidual.localOp (0 : Fin 4) (K j) *ᵥ ψ) w‖ ^ 2) *
          BaiResidual.residualSum
            (((Real.sqrt (∑ w, ‖(BaiResidual.localOp (0 : Fin 4) (K j) *ᵥ ψ) w‖ ^ 2))⁻¹ : ℂ) •
              (BaiResidual.localOp (0 : Fin 4) (K j) *ᵥ ψ))) ≤
        BaiResidual.residualSum ψ
