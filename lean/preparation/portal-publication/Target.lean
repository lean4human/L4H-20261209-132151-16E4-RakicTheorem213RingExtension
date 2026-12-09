import Mathlib.Algebra.Ring.Defs

universe u

/-- The group inverse equations in Rakić, §1, equations (1), (2), and (5). -/
def rakic213GroupInverse {R : Type u} [Ring R] (a x : R) : Prop :=
  a * x * a = a ∧ x * a * x = x ∧ a * x = x * a

/-- The inner-inverse witness for the minus order in Rakić, §1. -/
def rakic213MinusLE {R : Type u} [Ring R] (a b : R) : Prop :=
  ∃ x : R, a * x * a = a ∧ x * a = x * b ∧ a * x = b * x

/-- The ring case of the extension question in Rakić, §4, for Theorem 2.13. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [Ring R] (a b aInv bInv : R),
    rakic213GroupInverse a aInv → rakic213GroupInverse b bInv →
      ((rakic213MinusLE a b ∧ rakic213GroupInverse (b - a) (bInv - aInv)) ↔
        (a ^ 3 = a * b * a ∧ a ^ 3 = a * b ^ 2 ∧ a ^ 3 = b ^ 2 * a ∧
          (b - a) ^ 3 = b ^ 3 - a ^ 3))
