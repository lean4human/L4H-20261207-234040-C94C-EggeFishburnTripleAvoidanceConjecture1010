import Mathlib

/-- Classical containment. The pattern entries give the ranks of a subsequence.
    The selected values are strictly increasing with rank. -/
def EggeFishburnTenTen.occurs (pattern word : List ℕ) : Prop :=
  let ranks := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ r, 1 ≤ r → r < ranks → value r < value (r + 1)) ∧
    (∀ r, 1 ≤ r → r ≤ ranks → value r ∈ word) ∧
    (pattern.map value).Sublist word

/-- Fishburn avoidance in zero-based positions. The bound on the last position
    also puts both adjacent positions within the list. -/
def EggeFishburnTenTen.isFishburn (word : List ℕ) : Prop :=
  ∀ i j, i + 1 < j → j < word.length →
    ¬ (word.getD i 0 = word.getD j 0 + 1 ∧
      word.getD j 0 + 1 < word.getD (i + 1) 0)

/-- Ordinary permutations of 1 through n avoiding each listed pattern. -/
def EggeFishburnTenTen.classicalAvoiders
    (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧ ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- Fishburn permutations of 1 through n avoiding each listed pattern. -/
def EggeFishburnTenTen.fishburnAvoiders
    (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧ isFishburn word ∧
    ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- Egge's Conjecture 10.10 (arXiv:2208.01484v1), including the empty permutation. -/
def wishpool_target_prop : Prop :=
  open EggeFishburnTenTen in
  ∀ n : ℕ,
    (fishburnAvoiders n [[2, 1, 4, 3], [1, 4, 2, 3], [3, 1, 2, 4]]).ncard =
      (classicalAvoiders n [[3, 2, 1], [2, 1, 4, 3], [3, 1, 2, 4]]).ncard ∧
    (classicalAvoiders n [[3, 2, 1], [2, 1, 4, 3], [3, 1, 2, 4]]).ncard =
      (classicalAvoiders n [[2, 3, 1], [4, 1, 3, 2], [2, 1, 3, 4]]).ncard
