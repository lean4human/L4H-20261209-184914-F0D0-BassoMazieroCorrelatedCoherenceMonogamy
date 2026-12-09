import Mathlib

open scoped BigOperators

/-- The sum of the moduli of the off-diagonal entries in the chosen basis. -/
noncomputable def BassoMaziero.l1Coherence {n : Type*} [Fintype n] [DecidableEq n]
    (ρ : Matrix n n ℂ) : ℝ := ∑ i, ∑ j, if i = j then 0 else ‖ρ i j‖

/-- The partial trace of the pure state over the parties outside `S`. -/
noncomputable def BassoMaziero.reducedState {d : Fin 3 → ℕ} (S : Finset (Fin 3))
    (ψ : ((i : Fin 3) → Fin (d i)) → ℂ) :
    Matrix ((i : S) → Fin (d i.val)) ((i : S) → Fin (d i.val)) ℂ :=
  let join := (Equiv.piEquivPiSubtypeProd (· ∈ S) (fun i => Fin (d i))).symm
  fun x y => ∑ z : (i : {i : Fin 3 // i ∉ S}) → Fin (d i.val),
    ψ (join (x, z)) * star (ψ (join (y, z)))

/-- The monogamy difference in Eq. (33), with parties indexed by `0`, `1`, and `2`. -/
noncomputable def BassoMaziero.monogamyGap {d : Fin 3 → ℕ}
    (ψ : ((i : Fin 3) → Fin (d i)) → ℂ) : ℝ :=
  BassoMaziero.l1Coherence (BassoMaziero.reducedState (d := d) Finset.univ ψ) +
    BassoMaziero.l1Coherence (BassoMaziero.reducedState (d := d) {0} ψ) +
    BassoMaziero.l1Coherence (BassoMaziero.reducedState (d := d) {1} ψ) +
    BassoMaziero.l1Coherence (BassoMaziero.reducedState (d := d) {2} ψ) -
    (BassoMaziero.l1Coherence (BassoMaziero.reducedState (d := d) {0, 1} ψ) +
      BassoMaziero.l1Coherence (BassoMaziero.reducedState (d := d) {0, 2} ψ) +
      BassoMaziero.l1Coherence (BassoMaziero.reducedState (d := d) {1, 2} ψ))

/-- Basso–Maziero's conjecture for all finite-dimensional tripartite pure states. -/
def wishpool_target_prop : Prop :=
  ∀ (d : Fin 3 → ℕ), (∀ i, 0 < d i) →
    ∀ ψ : ((i : Fin 3) → Fin (d i)) → ℂ,
      ∑ x, Complex.normSq (ψ x) = 1 → 0 ≤ BassoMaziero.monogamyGap (d := d) ψ
