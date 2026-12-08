import Mathlib.Data.Multiset.Interval

/-- Two copies of each positive integer below `n`, followed by one copy of `n`. -/
def ChuSchreierMultisetQTwo.ground (n : ℕ) : Multiset ℕ :=
  ((Finset.Icc 1 (n - 1)).val.bind fun i => Multiset.replicate 2 i) + {n}

/-- Count each admissible submultiset once, with multiplicity in its cardinality. -/
def ChuSchreierMultisetQTwo.count (n : ℕ) : ℕ :=
  ((ChuSchreierMultisetQTwo.ground n).powerset.toFinset.filter fun F =>
    ∃ h : n ∈ F, Multiset.card F ≤ 2 * F.toFinset.min' ⟨n, Multiset.mem_toFinset.2 h⟩).card

def wishpool_target_prop : Prop :=
  ChuSchreierMultisetQTwo.count 1 = 1 ∧
  ChuSchreierMultisetQTwo.count 2 = 2 ∧
  ChuSchreierMultisetQTwo.count 3 = 4 ∧
  ∀ n : ℕ, 4 ≤ n →
    ChuSchreierMultisetQTwo.count n =
      ChuSchreierMultisetQTwo.count (n - 1) +
        2 * ChuSchreierMultisetQTwo.count (n - 2) +
        ChuSchreierMultisetQTwo.count (n - 3)
