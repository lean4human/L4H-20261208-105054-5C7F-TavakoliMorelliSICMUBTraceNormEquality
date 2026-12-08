-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Target
import D5.S3.QuantumBounds.SicMubCorrelationTraceNormEquality

open Matrix
open scoped Kronecker MatrixOrder
open D5.S3.QuantumBounds.SicMubCorrelationTraceNormEquality
open D5.S3.Quantum.Entanglement.TavakoliMorelliIncompleteMUB (MUBFamily)
open D5.S3.Quantum.Entanglement.TavakoliMorelliIncompleteEAM (proj_eq_outer)
open D5.S3.Quantum.Foundation.FiniteTraceDistance (traceNorm)

private theorem l4hSicMubProjector_eq {d : ℕ} (M : L4HSicMubCompleteMUB d)
    (p : Fin (d + 1) × Fin d) :
    L4HSicMubMUBProjector M p = MUBFamily.effect M p := by
  change _ = D5.S3.Quantum.Entanglement.TavakoliMorelliIncompleteEAM.proj
    (MUBFamily.ket M p.1 p.2)
  rw [proj_eq_outer]
  rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro dA dB hdA hdB SA SB MA MB ρ hρ htrace
  have hQ : L4HSicMubMUBCorrelation ρ MA MB = mubCorrelation ρ MA MB := by
    ext p q
    change (ρ * (L4HSicMubMUBProjector MA p ⊗ₖ L4HSicMubMUBProjector MB q)).trace =
      (ρ * (MUBFamily.effect MA p ⊗ₖ MUBFamily.effect MB q)).trace
    rw [l4hSicMubProjector_eq, l4hSicMubProjector_eq]
  rw [hQ]
  exact result dA dB hdA hdB SA SB MA MB ρ hρ htrace
