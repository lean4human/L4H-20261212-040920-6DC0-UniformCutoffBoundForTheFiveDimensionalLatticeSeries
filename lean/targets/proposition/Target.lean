import Mathlib

open MeasureTheory Set
open scoped BigOperators

def wishpool_target_prop : Prop :=
  let Lattice := Fin 5 → ℤ
  let Space := EuclideanSpace ℝ (Fin 5)

  let embed (k : Lattice) : Space := WithLp.toLp 2 (fun i => (k i : ℝ))

  let length (k : Lattice) : ℝ := ‖embed k‖

  let frequency (k : Lattice) : ℝ := ‖(2 * Real.pi) • embed k‖

  let LegalMask (ψ : Lattice → Lattice → ℝ) : Prop :=
    (∀ k l, 0 ≤ ψ k l ∧ ψ k l ≤ 1) ∧
    ∀ k l, ψ k l ≠ 0 → (9 / 64 : ℝ) * length k ≤ length l ∧
      length l ≤ (64 / 9 : ℝ) * length k

  let timeIntegral (q L A B : ℝ) : ℝ :=
    ∫ α in (0 : ℝ)..q, Real.exp (-L * (q - α)) *
      ∫ v : ℝ × ℝ in Icc (0 : ℝ) α ×ˢ Icc (0 : ℝ) α,
        Real.exp (-A * (q + α - 2 * v.1) - B * (q + α - 2 * v.2))

  let kernel (ψ : Lattice → Lattice → ℝ) (q : ℝ) (n m₁ m₂ : Lattice) : ℝ :=
    frequency (n - m₁) ^ 2 * ψ (n - m₁) m₁ *
      timeIntegral q (frequency (n - m₁) ^ 4)
        (frequency (m₁ - m₂) ^ 4) (frequency m₂ ^ 4)

  let cutoffWeight {F : Type} [NormedAddCommGroup F] (ζ : Space → F)
      (ε : ℝ) (m₁ m₂ : Lattice) : ℝ :=
    ‖ζ (ε • embed (m₁ - m₂))‖ ^ 2 * ‖ζ (ε • embed m₂)‖ ^ 2

  let phi {F : Type} [NormedAddCommGroup F] (ζ : Space → F)
      (ψ : Lattice → Lattice → ℝ) (ε q : ℝ) (n : Lattice) : ℝ :=
    ∑' m : Lattice × Lattice, kernel ψ q n m.1 m.2 * cutoffWeight ζ ε m.1 m.2

  let delta {F : Type} [NormedAddCommGroup F] (ζ : Space → F)
      (ψ : Lattice → Lattice → ℝ) (ε r : ℝ) (u : Lattice) : ℝ :=
    phi ζ ψ ε r u - phi ζ ψ ε r 0

  let SmoothCutoff {F : Type} [RCLike F] (ζ : Space → F) : Prop :=
    ContDiff ℝ (⊤ : ℕ∞) ζ ∧ HasCompactSupport ζ ∧ ζ 0 = 1

  let UniformEstimate {F : Type} [RCLike F] (ζ : Space → F) : Prop :=
    ∃ C : ℝ, 0 ≤ C ∧ ∃ δ : ℝ, 0 < δ ∧
      ∀ ψ : Lattice → Lattice → ℝ, LegalMask ψ →
      ∀ r : ℝ, 0 ≤ r → ∀ u : Lattice, ∀ ε₁ ε₂ : ℝ, 0 < ε₁ → 0 < ε₂ →
        |delta ζ ψ ε₂ r u - delta ζ ψ ε₁ r u| ≤ C * |ε₂ - ε₁| ^ δ

  (∀ ζ : Space → ℝ, SmoothCutoff ζ → UniformEstimate ζ) ∧
  (∀ ζ : Space → ℂ, SmoothCutoff ζ → UniformEstimate ζ)
