import Mathlib

def wishpool_target_prop : Prop :=
  -- The fields are the size, the strict order, and the marked strict covers.
  let PosetData := ℕ × (ℕ → ℕ → Prop) × (ℕ → ℕ → Prop)
  let singleton : PosetData := (1, (fun _ _ => False), (fun _ _ => False))
  -- The modes are disjoint union, weak ordinal sum, and strict ordinal sum.
  let combine : Option Bool → PosetData → PosetData → PosetData :=
    fun mode P Q =>
      let n := P.1
      let m := Q.1
      let fromLeftToRight : ℕ → ℕ → Prop :=
        fun i j => i < n ∧ n ≤ j ∧ j < n + m
      let within : (ℕ → ℕ → Prop) → (ℕ → ℕ → Prop) → ℕ → ℕ → Prop :=
        fun left right i j =>
          (i < n ∧ j < n ∧ left i j) ∨
            (n ≤ i ∧ i < n + m ∧ n ≤ j ∧ j < n + m ∧ right (i - n) (j - n))
      (n + m,
        (fun i j => within P.2.1 Q.2.1 i j ∨ (mode ≠ none ∧ fromLeftToRight i j)),
        (fun i j =>
          within P.2.2 Q.2.2 i j ∨
            (mode = some true ∧ fromLeftToRight i j ∧
              (∀ k : ℕ, k < n → ¬ P.2.1 i k) ∧
              (∀ k : ℕ, k < m → ¬ Q.2.1 k (j - n)))))
  -- Membership in every class closed under the constructors gives the least class.
  let fair : PosetData → Prop :=
    fun P =>
      ∀ S : PosetData → Prop, S singleton →
        (∀ (mode : Option Bool) (A B : PosetData), S A → S B → S (combine mode A B)) →
        S P
  -- Color c represents the positive integer c + 1.
  let coefficient : PosetData → Finsupp ℕ ℕ → ℕ :=
    fun P exponent =>
      Nat.card {f : Fin P.1 → ℕ //
        (∀ i j : Fin P.1,
          (P.2.1 i.val j.val → f i ≤ f j) ∧ (P.2.2 i.val j.val → f i < f j)) ∧
        (∀ c : ℕ, Nat.card {i : Fin P.1 // f i = c} = exponent c)}
  ∀ P Q : PosetData, fair P → fair Q →
    (∀ exponent : Finsupp ℕ ℕ, coefficient P exponent = coefficient Q exponent) →
    ∃ e : Fin P.1 ≃ Fin Q.1,
      ∀ i j : Fin P.1,
        (P.2.1 i.val j.val ↔ Q.2.1 (e i).val (e j).val) ∧
        (P.2.2 i.val j.val ↔ Q.2.2 (e i).val (e j).val)
