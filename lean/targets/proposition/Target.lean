import Mathlib.Analysis.Matrix.Order

open Matrix Complex
open scoped MatrixOrder

abbrev OrthocrossPair (d : ℕ) := {p : Fin d × Fin d // p.1 < p.2}
abbrev OrthocrossIndex (d : ℕ) := Fin d ⊕ OrthocrossPair d ⊕ OrthocrossPair d

noncomputable def orthocrossVector {d : ℕ} : OrthocrossIndex d → Fin d → ℂ
  | .inl j => Pi.single j 1
  | .inr (.inl p) => Pi.single p.1.1 1 + Pi.single p.1.2 1
  | .inr (.inr p) => Pi.single p.1.1 1 + Pi.single p.1.2 I

noncomputable def orthocrossWeight {d : ℕ} : OrthocrossIndex d → ℂ
  | .inl _ => 1
  | .inr _ => 1 / 2

noncomputable def orthocrossProjector {d : ℕ} (U : Matrix (Fin d) (Fin d) ℂ)
    (a : OrthocrossIndex d) : Matrix (Fin d) (Fin d) ℂ :=
  orthocrossWeight a • vecMulVec (U *ᵥ orthocrossVector a) (star (U *ᵥ orthocrossVector a))

noncomputable def orthocrossFrame {d : ℕ} (U : Matrix (Fin d) (Fin d) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  ∑ a, orthocrossProjector U a

noncomputable def orthocrossEffect {d : ℕ} (U : Matrix (Fin d) (Fin d) ℂ)
    (a : OrthocrossIndex d) : Matrix (Fin d) (Fin d) ℂ :=
  let S := CFC.sqrt ((orthocrossFrame U)⁻¹)
  S * orthocrossProjector U a * S

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ), 0 < d → ∀ (U : Matrix.unitaryGroup (Fin d) ℂ) (a b : OrthocrossIndex d),
    a ≠ b → (orthocrossEffect (U : Matrix (Fin d) (Fin d) ℂ) a *
      orthocrossEffect (U : Matrix (Fin d) (Fin d) ℂ) b).trace ≠ 0
