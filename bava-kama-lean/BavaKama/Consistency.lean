import BavaKama.Basic

/-!
# When rulings contradict each other

A ruling is a constraint on how cases are decided: given a decision `f`, saying for each case
what the outcome is, the ruling either holds of `f` or does not. A set of rulings is
*consistent* when one decision satisfies all of them, and *contradictory* when none does.

That is the whole method of `BavaKama.Contradictions`: for each clash, the rulings read
literally are proved contradictory (no decision satisfies them), and the rulings as the
Gemara (or, where marked, this project) qualifies them are proved consistent by exhibiting a
decision that satisfies them all.
-/

namespace BavaKama

/-- A constraint on how the cases in `α` are decided, with outcomes in `β`. -/
abbrev Ruling (α β : Type) := (α → β) → Prop

/-- Some single decision satisfies every ruling in the list. -/
def Consistent {α β : Type} (rs : List (Ruling α β)) : Prop :=
  ∃ f : α → β, ∀ r ∈ rs, r f

/-- Two rulings in a list that no decision can satisfy together make the list contradictory. -/
theorem not_consistent_of {α β : Type} {rs : List (Ruling α β)} {r₁ r₂ : Ruling α β}
    (h₁ : r₁ ∈ rs) (h₂ : r₂ ∈ rs) (h : ∀ f, r₁ f → r₂ f → False) : ¬ Consistent rs :=
  fun ⟨f, hf⟩ => h f (hf r₁ h₁) (hf r₂ h₂)

/-- Adding rulings never repairs a contradiction. -/
theorem Consistent.of_sublist {α β : Type} {rs ss : List (Ruling α β)}
    (hsub : ∀ r ∈ rs, r ∈ ss) (h : Consistent ss) : Consistent rs :=
  let ⟨f, hf⟩ := h
  ⟨f, fun r hr => hf r (hsub r hr)⟩

end BavaKama
