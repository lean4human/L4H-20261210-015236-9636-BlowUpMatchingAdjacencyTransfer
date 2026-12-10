-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.Dynamics.BlowUpMatchingAdjacencyTransfer

open Matrix Complex Finset
open scoped BigOperators Matrix.Norms.Operator
open D5.S3.Quantum.Dynamics.BlowUpMatchingAdjacencyTransfer
open D5.S3.Quantum.Dynamics.RationalWeightPathTransfer
open D5.S3.Zeros.Convolution.PerfectMatchingCount (FixedPointFreeInvolution)

theorem wishpool_solution : wishpool_target_prop := by
  intro m n g inst v ρ _hnpos hn hinv hfree hv j
  let matching : FixedPointFreeInvolution (Fin n) := ⟨ρ, ⟨hinv, hfree⟩⟩
  have hv' : IntegralSupport g v := hv
  have h := result m n g v matching hv' hn j
  unfold HasPST at h
  rw [hamiltonianPropagator_neg] at h
  exact h
