import Mathlib

open scoped BigOperators

private instance houZhaoFirstOrderDistancePrime : Fact (Nat.Prime 3) := ⟨by decide⟩

/-- The coordinate space over an arbitrary finite field. -/
abbrev HouZhaoFirstOrderDistanceRange.V (K : Type) (n : ℕ) := Fin n → K

/-- Independent directions parametrize every affine s-plane without repetitions. -/
def HouZhaoFirstOrderDistanceRange.SumFree (K : Type) [Field K] [Fintype K] {n : ℕ}
    (s : ℕ) (f : HouZhaoFirstOrderDistanceRange.V K n → HouZhaoFirstOrderDistanceRange.V K n) : Prop :=
  ∀ (a : HouZhaoFirstOrderDistanceRange.V K n) (u : Fin s → HouZhaoFirstOrderDistanceRange.V K n), LinearIndependent K u →
    (∑ c : Fin s → K, f (a + ∑ i, c i • u i)) ≠ 0

/-- All reduced monomials in the source Reed–Muller degree range. -/
abbrev HouZhaoFirstOrderDistanceRange.Monomials (K : Type) [Fintype K] (n s : ℕ) :=
  {e : Fin n → Fin (Fintype.card K) //
    ∑ i, (e i).val ≤ s * (Fintype.card K - 1) - 1}

/-- The original monomial rows together with all function-coordinate rows. -/
def HouZhaoFirstOrderDistanceRange.parityMatrix (K : Type) [Field K] [Fintype K] (n s : ℕ)
    (f : HouZhaoFirstOrderDistanceRange.V K n → HouZhaoFirstOrderDistanceRange.V K n) : Matrix (HouZhaoFirstOrderDistanceRange.Monomials K n s ⊕ Fin n) (HouZhaoFirstOrderDistanceRange.V K n) K :=
  fun r x => match r with
  | .inl e => ∏ i, x i ^ (e.val i).val
  | .inr i => f x i

/-- The original code C_s(f) is the kernel of this linear map. -/
def HouZhaoFirstOrderDistanceRange.parityCheck (K : Type) [Field K] [Fintype K] (n s : ℕ)
    (f : HouZhaoFirstOrderDistanceRange.V K n → HouZhaoFirstOrderDistanceRange.V K n) :
    (HouZhaoFirstOrderDistanceRange.V K n → K) →ₗ[K] ((HouZhaoFirstOrderDistanceRange.Monomials K n s ⊕ Fin n) → K) :=
  (HouZhaoFirstOrderDistanceRange.parityMatrix K n s f).mulVecLin

/-- The least nonzero Hamming weight; the zero code has value infinity. -/
noncomputable def HouZhaoFirstOrderDistanceRange.minimumWeight (K : Type) [Field K] [Fintype K] [DecidableEq K]
    (n s : ℕ) (f : HouZhaoFirstOrderDistanceRange.V K n → HouZhaoFirstOrderDistanceRange.V K n) : ℕ∞ :=
  sInf {d | ∃ w : HouZhaoFirstOrderDistanceRange.V K n → K,
    w ≠ 0 ∧ HouZhaoFirstOrderDistanceRange.parityCheck K n s f w = 0 ∧ (hammingNorm w : ℕ∞) = d}

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ (d : ℕ∞),
    (∃ f : HouZhaoFirstOrderDistanceRange.V (ZMod 3) n →
        HouZhaoFirstOrderDistanceRange.V (ZMod 3) n,
      HouZhaoFirstOrderDistanceRange.SumFree (ZMod 3) 1 f ∧
        HouZhaoFirstOrderDistanceRange.minimumWeight (ZMod 3) n 1 f = d) ↔
      d = 4 ∨ d = 5
