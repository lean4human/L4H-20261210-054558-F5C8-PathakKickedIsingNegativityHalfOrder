import Mathlib

open Matrix
open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator

abbrev PathakKickedIsing.Basis (L : ℕ) := Fin L → Fin 2

noncomputable def PathakKickedIsing.qubitX : Matrix (Fin 2) (Fin 2) ℂ :=
  !![0, 1; 1, 0]

noncomputable def PathakKickedIsing.qubitZ : Matrix (Fin 2) (Fin 2) ℂ :=
  !![1, 0; 0, -1]

noncomputable def PathakKickedIsing.tensorOp {L : ℕ}
    (M : Fin L → Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (PathakKickedIsing.Basis L) (PathakKickedIsing.Basis L) ℂ :=
  Matrix.of fun x y => ∏ i, M i (x i) (y i)

noncomputable def PathakKickedIsing.localOp {L : ℕ} (i : Fin L)
    (M : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (PathakKickedIsing.Basis L) (PathakKickedIsing.Basis L) ℂ :=
  PathakKickedIsing.tensorOp (Function.update (fun _ => 1) i M)

noncomputable def PathakKickedIsing.hIsing {L : ℕ} (h : Fin L → ℝ) :
    Matrix (PathakKickedIsing.Basis L) (PathakKickedIsing.Basis L) ℂ :=
  let Z := fun i : Fin L => PathakKickedIsing.localOp i PathakKickedIsing.qubitZ
  ((Real.pi / 4 : ℝ) : ℂ) • (∑ i, Z i * Z (finRotate L i)) + ∑ i, (h i : ℂ) • Z i

noncomputable def PathakKickedIsing.hKick (L : ℕ) :
    Matrix (PathakKickedIsing.Basis L) (PathakKickedIsing.Basis L) ℂ :=
  ((-Real.pi / 4 : ℝ) : ℂ) •
    ∑ i : Fin L, PathakKickedIsing.localOp i PathakKickedIsing.qubitX

noncomputable def PathakKickedIsing.floquet {L : ℕ} (h : Fin L → ℝ) :
    Matrix (PathakKickedIsing.Basis L) (PathakKickedIsing.Basis L) ℂ :=
  NormedSpace.exp (-Complex.I • PathakKickedIsing.hKick L) *
    NormedSpace.exp (-Complex.I • PathakKickedIsing.hIsing h)

noncomputable def PathakKickedIsing.initial {L : ℕ} (θ φ : Fin L → ℝ) :
    PathakKickedIsing.Basis L → ℂ :=
  fun x => ∏ i, if x i = 0 then (Real.cos (θ i / 2) : ℂ)
    else Complex.exp (Complex.I * (φ i : ℂ)) * (Real.sin (θ i / 2) : ℂ)

noncomputable def PathakKickedIsing.evolved {L : ℕ} (h θ φ : Fin L → ℝ) (t : ℤ) :
    PathakKickedIsing.Basis L → ℂ :=
  (PathakKickedIsing.floquet h ^ t) *ᵥ PathakKickedIsing.initial θ φ

/-- Standard Bloch angle ranges for the product-state coordinates. -/
def PathakKickedIsing.blochAngles {L : ℕ} (θ φ : Fin L → ℝ) : Prop :=
  ∀ i, θ i ∈ Set.Icc 0 Real.pi ∧ φ i ∈ Set.Icc 0 (2 * Real.pi)

/-- The complement of the two solvable classes in these angle ranges. -/
def PathakKickedIsing.generic {L : ℕ} (θ : Fin L → ℝ) : Prop :=
  ¬ (∀ i, θ i = Real.pi / 2) ∧ ¬ (∀ i, θ i = 0 ∨ θ i = Real.pi)

def PathakKickedIsing.contiguous {L : ℕ} (A B C : Finset (Fin L)) : Prop :=
  ∃ o a b : ℕ, 0 < a ∧ a < b ∧ b < L ∧
    A = Finset.univ.filter (fun i => ((finRotate L ^ o) i).val < a) ∧
    B = Finset.univ.filter (fun i => a ≤ ((finRotate L ^ o) i).val ∧
      ((finRotate L ^ o) i).val < b) ∧
    C = Finset.univ.filter (fun i => b ≤ ((finRotate L ^ o) i).val)

abbrev PathakKickedIsing.Outside {L : ℕ} (s : Finset (Fin L)) := {i : Fin L // i ∉ s}

def PathakKickedIsing.joinParts {L : ℕ} (A B : Finset (Fin L))
    (x : A → Fin 2) (y : B → Fin 2) (z : PathakKickedIsing.Outside (A ∪ B) → Fin 2) :
    PathakKickedIsing.Basis L :=
  fun i => if hA : i ∈ A then x ⟨i, hA⟩ else
    if hB : i ∈ B then y ⟨i, hB⟩ else
      z ⟨i, Finset.notMem_union.mpr ⟨hA, hB⟩⟩

noncomputable def PathakKickedIsing.partialTraceRight {a b : Type*} [Fintype b]
    (ρ : Matrix (a × b) (a × b) ℂ) : Matrix a a ℂ :=
  Matrix.of fun x y => ∑ z : b, ρ (x, z) (y, z)

noncomputable def PathakKickedIsing.partialTraceLeft {a b : Type*} [Fintype a]
    (ρ : Matrix (a × b) (a × b) ℂ) : Matrix b b ℂ :=
  Matrix.of fun x y => ∑ z : a, ρ (z, x) (z, y)

noncomputable def PathakKickedIsing.reducedAB {L : ℕ} (A B : Finset (Fin L))
    (ψ : PathakKickedIsing.Basis L → ℂ) :
    Matrix ((A → Fin 2) × (B → Fin 2)) ((A → Fin 2) × (B → Fin 2)) ℂ :=
  let ψABC (p : ((A → Fin 2) × (B → Fin 2)) × (PathakKickedIsing.Outside (A ∪ B) → Fin 2)) :=
    ψ (PathakKickedIsing.joinParts A B p.1.1 p.1.2 p.2)
  PathakKickedIsing.partialTraceRight (vecMulVec ψABC (star ψABC))

def PathakKickedIsing.partialTransposeB {a b : Type*}
    (ρ : Matrix (a × b) (a × b) ℂ) : Matrix (a × b) (a × b) ℂ :=
  Matrix.of fun x y => ρ (x.1, y.2) (y.1, x.2)

noncomputable def PathakKickedIsing.logNegativity {a b : Type*} [Fintype a] [Fintype b]
    [DecidableEq a] [DecidableEq b] (ρ : Matrix (a × b) (a × b) ℂ) : ℝ :=
  Real.log (Matrix.trace (CFC.abs (PathakKickedIsing.partialTransposeB ρ))).re

noncomputable def PathakKickedIsing.renyiHalf {n : Type*} [Fintype n] [DecidableEq n]
    (ρ : Matrix n n ℂ) : ℝ :=
  2 * Real.log (Matrix.trace (cfc Real.sqrt ρ)).re

noncomputable def PathakKickedIsing.mutualHalf {a b : Type*} [Fintype a] [Fintype b]
    [DecidableEq a] [DecidableEq b] (ρ : Matrix (a × b) (a × b) ℂ) : ℝ :=
  PathakKickedIsing.renyiHalf (PathakKickedIsing.partialTraceRight ρ) +
    PathakKickedIsing.renyiHalf (PathakKickedIsing.partialTraceLeft ρ) -
    PathakKickedIsing.renyiHalf ρ

/-- The exact finite-chain equality in Pathak's Conjecture 1 at Rényi order one half. -/
def wishpool_target_prop : Prop :=
  ∀ (L : ℕ) (h θ φ : Fin L → ℝ) (A B C : Finset (Fin L)) (t : ℤ),
    PathakKickedIsing.contiguous A B C → PathakKickedIsing.blochAngles θ φ →
    PathakKickedIsing.generic θ →
      2 * PathakKickedIsing.logNegativity
          (PathakKickedIsing.reducedAB A B (PathakKickedIsing.evolved h θ φ t)) =
        PathakKickedIsing.mutualHalf
          (PathakKickedIsing.reducedAB A B (PathakKickedIsing.evolved h θ φ t))
