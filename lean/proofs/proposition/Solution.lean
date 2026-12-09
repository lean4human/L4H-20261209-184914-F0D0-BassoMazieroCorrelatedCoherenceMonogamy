-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Information.CorrelatedCoherenceMonogamyRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Quantum.Information.CorrelatedCoherenceMonogamyRefutation.result
  intro ψ hψ
  have h₂ := h (fun _ => 2) (fun _ => Nat.zero_lt_succ 1) ψ hψ
  simpa only [BassoMaziero.monogamyGap, BassoMaziero.l1Coherence, BassoMaziero.reducedState,
    D5.S3.Quantum.Information.CorrelatedCoherenceMonogamyRefutation.monogamyGap,
    D5.S3.Quantum.Information.CorrelatedCoherenceMonogamyRefutation.l1Coherence,
    D5.S3.Quantum.Entanglement.PurityTimeReversalOverlapMinimum.reducedState,
    D5.S3.Quantum.Entanglement.PurityTimeReversalOverlapMinimum.join,
    D5.S3.Quantum.Information.PartialTraceMutualInformation.partialTraceRight,
    Matrix.of_apply] using h₂
