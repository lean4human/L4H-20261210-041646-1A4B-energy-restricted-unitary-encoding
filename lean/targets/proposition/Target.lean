import Mathlib

open _root_.Matrix
open scoped BigOperators ComplexOrder MatrixOrder Kronecker InnerProductSpace

/-- A positive operator valued measurement on a finite-dimensional space. -/
def EnergyRestrictedEncoding.IsPOVM {n B : Type} [Fintype n] [DecidableEq n] [Fintype B]
    (M : B → Matrix n n ℂ) : Prop :=
  (∀ b, (M b).PosSemidef) ∧ ∑ b, M b = 1

/-- A shared unit vector, local unitary encodings, and joint POVMs. -/
def EnergyRestrictedEncoding.UnitaryStrategy {X Y B : Type} [Fintype B] {dA dB : ℕ}
    (Ψ : Fin dA × Fin dB → ℂ) (_U : X → unitaryGroup (Fin dA) ℂ)
    (M : Y → B → Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ) : Prop :=
  (∑ i, Complex.normSq (Ψ i)) = 1 ∧ ∀ y, EnergyRestrictedEncoding.IsPOVM (M y)

/-- Alice acts on her factor and transmits it to Bob. -/
noncomputable def EnergyRestrictedEncoding.encoded {X : Type} {dA dB : ℕ}
    (Ψ : Fin dA × Fin dB → ℂ)
    (U : X → unitaryGroup (Fin dA) ℂ) (x : X) : Fin dA × Fin dB → ℂ :=
  ((U x : Matrix (Fin dA) (Fin dA) ℂ) ⊗ₖ (1 : Matrix (Fin dB) (Fin dB) ℂ)) *ᵥ Ψ

/-- The Born probability of an outcome of the joint measurement. -/
noncomputable def EnergyRestrictedEncoding.unitaryProb {X Y B : Type} {dA dB : ℕ}
    (Ψ : Fin dA × Fin dB → ℂ)
    (U : X → unitaryGroup (Fin dA) ℂ)
    (M : Y → B → Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ)
    (b : B) (x : X) (y : Y) : ℝ :=
  (star (EnergyRestrictedEncoding.encoded Ψ U x) ⬝ᵥ (M y b *ᵥ EnergyRestrictedEncoding.encoded Ψ U x)).re

/-- The vacuum population of Alice's reduced message. -/
noncomputable def EnergyRestrictedEncoding.unitaryVacuum {X : Type} {dA dB : ℕ} [NeZero dA]
    (Ψ : Fin dA × Fin dB → ℂ) (U : X → unitaryGroup (Fin dA) ℂ) (x : X) : ℝ :=
  ∑ j, ‖EnergyRestrictedEncoding.encoded Ψ U x (0, j)‖ ^ 2

/-- Density messages represented by ensembles on any complex Hilbert space, with arbitrary
    discrete shared randomness and bounded positive-operator-valued measurements. -/
def EnergyRestrictedEncoding.QCStrategy {X Y B H L K : Type} [Fintype B] [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] [CompleteSpace H] (vac : H) (q : L → ℝ)
    (p : L → X → K → ℝ) (ψ : L → X → K → H)
    (N : L → Y → B → (H →L[ℂ] H)) : Prop :=
  ‖vac‖ = 1 ∧ (∀ l, 0 ≤ q l) ∧ HasSum q 1 ∧
    (∀ l x k, 0 ≤ p l x k) ∧ (∀ l x, HasSum (p l x) 1) ∧
    (∀ l x k, ‖ψ l x k‖ = 1) ∧
    ∀ l y, (∀ b, 0 ≤ N l y b) ∧ ∑ b, N l y b = 1

/-- Shared randomness and each message ensemble average the Born probabilities. -/
noncomputable def EnergyRestrictedEncoding.qcProb {X Y B H L K : Type}
    [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (q : L → ℝ) (p : L → X → K → ℝ) (ψ : L → X → K → H)
    (N : L → Y → B → (H →L[ℂ] H)) (b : B) (x : X) (y : Y) : ℝ :=
  ∑' l, q l * ∑' k, p l x k * (⟪ψ l x k, N l y b (ψ l x k)⟫_ℂ).re

/-- The energy constraint averages vacuum populations over both distributions. -/
noncomputable def EnergyRestrictedEncoding.qcVacuum {X H L K : Type}
    [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (vac : H) (q : L → ℝ) (p : L → X → K → ℝ) (ψ : L → X → K → H) (x : X) : ℝ :=
  ∑' l, q l * ∑' k, p l x k * ‖⟪vac, ψ l x k⟫_ℂ‖ ^ 2

/-- An arbitrary finite linear communication task. -/
noncomputable def EnergyRestrictedEncoding.taskValue {X Y B : Type} [Fintype X] [Fintype Y] [Fintype B]
    (c p : B → X → Y → ℝ) : ℝ := ∑ b, ∑ x, ∑ y, c b x y * p b x y

/-- Unitary entanglement assistance would be resourceless for every finite task. -/
def wishpool_target_prop : Prop :=
  ∀ (X Y B : Type) [Fintype X] [Fintype Y] [Fintype B]
    (c : B → X → Y → ℝ) (ω : ℝ), 0 ≤ ω → ω < 1 / 2 →
    ∀ (dA dB : ℕ) [NeZero dA] (Ψ : Fin dA × Fin dB → ℂ)
      (U : X → unitaryGroup (Fin dA) ℂ)
      (M : Y → B → Matrix (Fin dA × Fin dB) (Fin dA × Fin dB) ℂ),
      EnergyRestrictedEncoding.UnitaryStrategy Ψ U M →
      (∀ x, 1 - ω ≤ EnergyRestrictedEncoding.unitaryVacuum Ψ U x) →
      ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
        (_ : CompleteSpace H) (vac : H) (L K : Type) (q : L → ℝ)
        (p : L → X → K → ℝ) (ψ : L → X → K → H)
        (N : L → Y → B → (H →L[ℂ] H)),
        EnergyRestrictedEncoding.QCStrategy vac q p ψ N ∧
          (∀ x, 1 - ω ≤ EnergyRestrictedEncoding.qcVacuum vac q p ψ x) ∧
          EnergyRestrictedEncoding.taskValue c (EnergyRestrictedEncoding.unitaryProb Ψ U M) ≤
            EnergyRestrictedEncoding.taskValue c (EnergyRestrictedEncoding.qcProb q p ψ N)
