import Mathlib.Analysis.Matrix.Order
import Mathlib.LinearAlgebra.Matrix.Kronecker

open Matrix
open scoped ComplexOrder Kronecker MatrixOrder

/-- The unit vectors of a SIC measurement in local dimension d. -/
def L4HSicMubSICFamily (d : ℕ) :=
  {ψ : Fin (d * d) → Fin d → ℂ //
    (∀ i, star (ψ i) ⬝ᵥ ψ i = 1) ∧
      ∀ i j, i ≠ j → ‖star (ψ i) ⬝ᵥ ψ j‖ ^ 2 = 1 / ((d : ℝ) + 1)}

/-- A complete family of mutually unbiased orthonormal bases, stored by columns. -/
def L4HSicMubCompleteMUB (d : ℕ) :=
  {U : Fin (d + 1) → Matrix.unitaryGroup (Fin d) ℂ //
    ∀ l k, l ≠ k → ∀ a b,
      ‖((U l).valᴴ * (U k).val) a b‖ ^ 2 = 1 / (d : ℝ)}

noncomputable def L4HSicMubSICEffect {d : ℕ}
    (S : L4HSicMubSICFamily d) (i : Fin (d * d)) : Matrix (Fin d) (Fin d) ℂ :=
  ((d : ℂ)⁻¹) • vecMulVec (S.val i) (star (S.val i))

def L4HSicMubMUBProjector {d : ℕ}
    (M : L4HSicMubCompleteMUB d) (p : Fin (d + 1) × Fin d) :
    Matrix (Fin d) (Fin d) ℂ :=
  let v : Fin d → ℂ := fun i => (M.val p.1).val i p.2
  vecMulVec v (star v)

/-- The joint outcome table for the two local SIC measurements. -/
noncomputable def L4HSicMubSICCorrelation {dA dB : ℕ}
    (ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ)
    (SA : L4HSicMubSICFamily dA) (SB : L4HSicMubSICFamily dB) :
    Matrix (Fin (dA * dA)) (Fin (dB * dB)) ℂ :=
  of fun i j => (ρ * (L4HSicMubSICEffect SA i ⊗ₖ L4HSicMubSICEffect SB j)).trace

/-- The joint outcome table indexed on each side by basis and outcome. -/
def L4HSicMubMUBCorrelation {dA dB : ℕ}
    (ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ)
    (MA : L4HSicMubCompleteMUB dA) (MB : L4HSicMubCompleteMUB dB) :
    Matrix (Fin (dA + 1) × Fin dA) (Fin (dB + 1) × Fin dB) ℂ :=
  of fun p q => (ρ * (L4HSicMubMUBProjector MA p ⊗ₖ L4HSicMubMUBProjector MB q)).trace

/-- The sum of the singular values of a rectangular complex matrix. -/
noncomputable def L4HSicMubTraceNorm {m n : Type} [Fintype m] [Fintype n] [DecidableEq n]
    (A : Matrix m n ℂ) : ℝ :=
  (CFC.sqrt (Aᴴ * A)).trace.re

def wishpool_target_prop : Prop :=
  ∀ (dA dB : ℕ), 2 ≤ dA → 2 ≤ dB →
    ∀ (SA : L4HSicMubSICFamily dA) (SB : L4HSicMubSICFamily dB)
      (MA : L4HSicMubCompleteMUB dA) (MB : L4HSicMubCompleteMUB dB)
      (ρ : Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ),
      ρ.PosSemidef → ρ.trace = 1 →
        L4HSicMubTraceNorm (L4HSicMubMUBCorrelation ρ MA MB) =
          Real.sqrt (dA * (dA + 1)) * Real.sqrt (dB * (dB + 1)) *
            L4HSicMubTraceNorm (L4HSicMubSICCorrelation ρ SA SB)
