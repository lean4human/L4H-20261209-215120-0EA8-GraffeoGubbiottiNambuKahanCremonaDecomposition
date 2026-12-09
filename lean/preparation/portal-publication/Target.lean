import Mathlib

open Matrix
open scoped Matrix

/- The lift and target follow TrureTuring at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5,
   D5/S3/FluidDynamics/Solitons/NambuKahanCremonaDecomposition.lean, lines 26–55. -/

noncomputable def NambuCremonaTarget.nambuLinearPart (A B : Matrix (Fin 3) (Fin 3) ℝ) (x : Fin 3 → ℂ) :
    Matrix (Fin 3) (Fin 3) ℂ :=
  fun i j =>
    crossProduct (A.map (algebraMap ℝ ℂ) *ᵥ x)
        (B.map (algebraMap ℝ ℂ) *ᵥ (Pi.single j 1)) i +
      crossProduct (A.map (algebraMap ℝ ℂ) *ᵥ (Pi.single j 1))
        (B.map (algebraMap ℝ ℂ) *ᵥ x) i

/-- The source KHK matrix, with its linear part written by cross-product columns. -/
noncomputable def NambuCremonaTarget.kahanMatrix (A B : Matrix (Fin 3) (Fin 3) ℝ) (h : ℝ) (X : Fin 4 → ℂ) :
    Matrix (Fin 3) (Fin 3) ℂ :=
  (X 3) • (1 : Matrix (Fin 3) (Fin 3) ℂ) -
    (2 * (h : ℂ)) • NambuCremonaTarget.nambuLinearPart A B (fun i : Fin 3 => X i.castSucc)

/-- The homogeneous KHK lift of the quadratic Nambu system. -/
noncomputable def NambuCremonaTarget.kahan (A B : Matrix (Fin 3) (Fin 3) ℝ) (h : ℝ) (X : Fin 4 → ℂ) : Fin 4 → ℂ :=
  Fin.snoc ((NambuCremonaTarget.kahanMatrix A B h X).adjugate *ᵥ (fun i : Fin 3 => X i.castSucc))
    (NambuCremonaTarget.kahanMatrix A B h X).det

/-- The standard cubic Cremona lift in four homogeneous coordinates. -/
noncomputable def NambuCremonaTarget.cremona (X : Fin 4 → ℂ) : Fin 4 → ℂ :=
  ![X 1 * X 2 * X 3, X 0 * X 2 * X 3, X 0 * X 1 * X 3, X 0 * X 1 * X 2]

def wishpool_target_prop : Prop :=
  ∀ A B : Matrix (Fin 3) (Fin 3) ℝ, A.PosDef → B.PosDef →
    (∀ t : ℝ, 2 ≤ (B - t • A).rank) →
      ∀ h : ℝ, 0 < h →
        ∃ l₁ l₂ : Matrix (Fin 4) (Fin 4) ℂ,
          IsUnit l₁.det ∧ IsUnit l₂.det ∧
            ∀ X : Fin 4 → ℂ, NambuCremonaTarget.kahan A B h X = l₂ *ᵥ NambuCremonaTarget.cremona (l₁ *ᵥ X)
