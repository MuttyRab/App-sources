/-!
# Bava Kama in Lean 4: shared vocabulary

Money is counted in *zuz* as exact rationals, so "half damages" (חצי נזק) is
exact and no rounding questions arise.
-/

namespace BavaKama

/-- Money, counted in zuz. -/
abbrev Zuz := Rat

/-- Where the damage happened. -/
inductive Domain where
  /-- רשות הרבים: the public domain. -/
  | reshutHarabim
  /-- רשות הניזק: the injured party's own property. -/
  | reshutHanizak
  deriving DecidableEq, Repr

/-- How much of the loss is paid. -/
inductive Measure where
  /-- פטור: exempt. -/
  | patur
  /-- חצי נזק: half damages. -/
  | chatziNezek
  /-- נזק שלם: full damages. -/
  | nezekShalem
  deriving DecidableEq, Repr

namespace Measure

/-- The share of the loss that is paid. -/
def fraction : Measure → Rat
  | patur => 0
  | chatziNezek => 1 / 2
  | nezekShalem => 1

/-- Strictness, for comparing rulings. -/
def rank : Measure → Nat
  | patur => 0
  | chatziNezek => 1
  | nezekShalem => 2

instance : LE Measure := ⟨fun a b => a.rank ≤ b.rank⟩

instance (a b : Measure) : Decidable (a ≤ b) :=
  inferInstanceAs (Decidable (a.rank ≤ b.rank))

/-- A stricter ruling never pays a smaller share of the loss. -/
theorem fraction_mono {a b : Measure} (h : a ≤ b) : a.fraction ≤ b.fraction := by
  change a.rank ≤ b.rank at h
  cases a <;> cases b <;> simp [rank] at h <;> simp [fraction] <;> grind

theorem fraction_nonneg (m : Measure) : 0 ≤ m.fraction := by
  cases m <;> simp [fraction] <;> grind

theorem fraction_le_one (m : Measure) : m.fraction ≤ 1 := by
  cases m <;> simp [fraction] <;> grind

end Measure

end BavaKama
