import BavaKama.Basic

/-!
# Mishnah 1:1: the four primary damagers and the logic of הצד השוה

> ארבעה אבות נזיקין: השור והבור והמבעה וההבער. לא הרי השור כהרי המבעה, ולא הרי המבעה
> כהרי השור. ולא זה וזה שיש בהן רוח חיים כהרי האש שאין בו רוח חיים. ולא זה וזה שדרכן
> לילך ולהזיק כהרי הבור שאין דרכו לילך ולהזיק. הצד השוה שבהן — שדרכן להזיק ושמירתן עליך.

The Mishnah argues that no one of the four could have been learned from the others, then
names what they share. Here each damager is a set of features, and learning one case from
others is the rule the Gemara uses throughout (a בנין אב from one source, a מה הצד from
several): it works when the new case has every feature the sources share. A feature of one
source that the new case lacks is a refutation (פירכא: "what about X, which has f?"). It is
answered when another source lacks that feature and is liable all the same ("Y will
prove it", יוכיח). `derivable_iff_dialectic` proves the two descriptions are the same rule.

We follow Shmuel's reading (Gemara 3b): *mav'eh* is damage by eating (שן), and the
Mishnah's *ox* is then damage by walking (רגל). The feature table holds only the
distinctions the Mishnah and the Gemara at 3b and 6a draw, so the theorems below are the
Mishnah's own claims, not a full account of which damager could be learned from which.
-/

namespace BavaKama.Avot

/-- The features the Mishnah and Gemara use to tell the damagers apart. -/
inductive Feature where
  /-- יש בו רוח חיים: it is alive. -/
  | ruachChayim
  /-- דרכו לילך ולהזיק: it moves about and does damage of itself. -/
  | darkoLelechUlehazik
  /-- יש הנאה להזיקו: it enjoys the damage (eating). Gemara 3b. -/
  | hanaahLehezeko
  /-- הזיקו מצוי: its damage is common (walking). Gemara 3b. -/
  | hezekoMatzui
  /-- תחלת עשייתו לנזק: from the moment it is made it is a hazard (a pit). Gemara 6a. -/
  | techilatAsiyatoLenezek
  /-- דרכן להזיק: it is their way to do damage. -/
  | darkanLehazik
  /-- שמירתן עליך: guarding them is your responsibility. -/
  | shmiratanAlecha
  deriving DecidableEq, Repr

namespace Feature

def all : List Feature :=
  [ruachChayim, darkoLelechUlehazik, hanaahLehezeko, hezekoMatzui,
   techilatAsiyatoLenezek, darkanLehazik, shmiratanAlecha]

theorem mem_all (f : Feature) : f ∈ all := by
  cases f <;> simp [all]

end Feature

/-- The four primary damagers, and one derived case from the Gemara. -/
inductive Damager where
  /-- השור: per Shmuel, damage by walking (רגל). -/
  | shor
  /-- המבעה: per Shmuel, damage by eating (שן). -/
  | maveh
  /-- הבור: the pit. -/
  | bor
  /-- ההבער: fire. -/
  | hever
  /-- אבנו סכינו ומשאו: a stone, knife or load left on a roof that an ordinary wind
  blew down, doing damage after it came to rest (Gemara 6a). -/
  | avnoSakinoUmasao
  deriving DecidableEq, Repr

open Feature in
/-- Which features each damager has. -/
def features : Damager → List Feature
  | .shor  => [ruachChayim, darkoLelechUlehazik, hezekoMatzui, darkanLehazik, shmiratanAlecha]
  | .maveh => [ruachChayim, darkoLelechUlehazik, hanaahLehezeko, darkanLehazik, shmiratanAlecha]
  | .hever => [darkoLelechUlehazik, darkanLehazik, shmiratanAlecha]
  | .bor   => [techilatAsiyatoLenezek, darkanLehazik, shmiratanAlecha]
  | .avnoSakinoUmasao => [darkanLehazik, shmiratanAlecha]

/-- הצד השוה: the features every source shares. -/
def commonFeatures (srcs : List Damager) : List Feature :=
  Feature.all.filter fun f => srcs.all fun s => f ∈ features s

theorem mem_commonFeatures {f : Feature} {srcs : List Damager} :
    f ∈ commonFeatures srcs ↔ ∀ s ∈ srcs, f ∈ features s := by
  simp [commonFeatures, Feature.mem_all, List.all_eq_true]

/-- `d` can be learned from `srcs` (a בנין אב from one source, a מה הצד from several):
there is at least one source, and `d` has every feature that all the sources share. -/
def Derivable (srcs : List Damager) (d : Damager) : Prop :=
  srcs ≠ [] ∧ ∀ f ∈ commonFeatures srcs, f ∈ features d

instance (srcs : List Damager) (d : Damager) : Decidable (Derivable srcs d) := by
  unfold Derivable; infer_instance

/-- A refutation (פירכא) of learning `d` from `s`: "what about `s`, which has `f`?",
where `d` lacks `f`. -/
def Pircha (s d : Damager) (f : Feature) : Prop :=
  f ∈ features s ∧ f ∉ features d

instance (s d : Damager) (f : Feature) : Decidable (Pircha s d f) := by
  unfold Pircha; infer_instance

/-- The dialectical form of a מה הצד: every refutation drawn from one source is answered by
another source that lacks the feature ("it will prove it", יוכיח). -/
def EveryPirchaAnswered (srcs : List Damager) (d : Damager) : Prop :=
  ∀ s ∈ srcs, ∀ f, Pircha s d f → ∃ s' ∈ srcs, f ∉ features s'

/-- The two ways of describing the argument agree: `d` has everything the sources share
exactly when every refutation is answered by another source. -/
theorem derivable_iff_dialectic (srcs : List Damager) (d : Damager) :
    Derivable srcs d ↔ srcs ≠ [] ∧ EveryPirchaAnswered srcs d := by
  constructor
  · rintro ⟨hne, hcommon⟩
    refine ⟨hne, ?_⟩
    intro s _ f ⟨_, hfd⟩
    apply Classical.byContradiction
    intro hno
    have hall : ∀ s' ∈ srcs, f ∈ features s' := by
      intro s' hs'
      apply Classical.byContradiction
      intro hf
      exact hno ⟨s', hs', hf⟩
    exact hfd (hcommon f (mem_commonFeatures.mpr hall))
  · rintro ⟨hne, hans⟩
    refine ⟨hne, ?_⟩
    intro f hf
    have hall := mem_commonFeatures.mp hf
    obtain ⟨s, hs⟩ := List.exists_mem_of_ne_nil srcs hne
    apply Classical.byContradiction
    intro hfd
    obtain ⟨s', hs', hf'⟩ := hans s hs f ⟨hall s hs, hfd⟩
    exact hf' (hall s' hs')

/-- Adding sources never blocks a derivation: what more sources share, fewer features,
is contained in what fewer sources share. -/
theorem Derivable.mono {S T : List Damager} {d : Damager}
    (hST : ∀ s ∈ S, s ∈ T) (h : Derivable S d) : Derivable T d := by
  obtain ⟨hne, hcommon⟩ := h
  refine ⟨?_, ?_⟩
  · obtain ⟨s, hs⟩ := List.exists_mem_of_ne_nil S hne
    intro hT
    have := hST s hs
    simp [hT] at this
  · intro f hf
    apply hcommon f
    exact mem_commonFeatures.mpr fun s hs => mem_commonFeatures.mp hf s (hST s hs)

/-! ## The Mishnah's claims -/

/-- לא הרי השור כהרי המבעה, ולא הרי המבעה כהרי השור: neither can be learned from the other.
Walking cannot be learned from eating, which the animal enjoys; eating cannot be learned
from walking, whose damage is common. -/
theorem lo_harei_hashor_keharei_hamaveh :
    ¬ Derivable [.maveh] .shor ∧ ¬ Derivable [.shor] .maveh := by decide

/-- The refutations behind the previous theorem, as the Gemara (3b) states them. -/
theorem lo_harei_hashor_pirchot :
    Pircha .maveh .shor .hanaahLehezeko ∧ Pircha .shor .maveh .hezekoMatzui := by decide

/-- ולא זה וזה שיש בהן רוח חיים כהרי האש שאין בו רוח חיים: fire cannot be learned even from
the two together, because what they share includes being alive. -/
theorem esh_not_from_shor_and_maveh : ¬ Derivable [.shor, .maveh] .hever := by decide

theorem shor_and_maveh_share_life : Feature.ruachChayim ∈ commonFeatures [.shor, .maveh] := by
  decide

/-- ולא זה וזה שדרכן לילך ולהזיק כהרי הבור: the pit cannot be learned from the other three,
since all three move about and do damage of themselves and the pit does not. -/
theorem bor_not_from_the_other_three : ¬ Derivable [.shor, .maveh, .hever] .bor := by decide

/-- ...and so from no selection of them either. -/
theorem bor_not_from_any_of_them (S : List Damager)
    (hS : ∀ s ∈ S, s ∈ [Damager.shor, .maveh, .hever]) : ¬ Derivable S .bor :=
  fun h => bor_not_from_the_other_three (h.mono hS)

/-- הצד השוה שבהן — שדרכן להזיק ושמירתן עליך: what all four share is exactly that it is
their way to do damage and guarding them is your responsibility. -/
theorem hatzad_hashaveh :
    commonFeatures [.shor, .bor, .maveh, .hever] = [.darkanLehazik, .shmiratanAlecha] := by
  decide

/-- So any damager whose way is to do damage, and which is yours to guard, is learned from
the four together. -/
theorem toldah_of_hatzad_hashaveh (d : Damager)
    (h1 : Feature.darkanLehazik ∈ features d) (h2 : Feature.shmiratanAlecha ∈ features d) :
    Derivable [.shor, .bor, .maveh, .hever] d := by
  refine ⟨by decide, ?_⟩
  rw [hatzad_hashaveh]
  intro f hf
  simp at hf
  rcases hf with rfl | rfl <;> assumption

/-! ## Gemara 6a: a stone, knife or load left on the roof -/

/-- Not from the pit alone: "what about a pit, which is a hazard from the moment it is
made?" (מה לבור שכן תחלת עשייתו לנזק). -/
theorem avno_not_from_bor : ¬ Derivable [.bor] .avnoSakinoUmasao := by decide

/-- Not from fire alone: "what about fire, whose way is to move about and do damage?"
(מה לאש שכן דרכו לילך ולהזיק). -/
theorem avno_not_from_esh : ¬ Derivable [.hever] .avnoSakinoUmasao := by decide

/-- But from the two together: fire answers the first refutation (אש תוכיח) and the pit
answers the second (בור יוכיח). -/
theorem avno_from_bor_and_esh : Derivable [.bor, .hever] .avnoSakinoUmasao := by decide

theorem esh_tochiach_bor_yochiach :
    (Pircha .bor .avnoSakinoUmasao .techilatAsiyatoLenezek ∧
      Feature.techilatAsiyatoLenezek ∉ features .hever) ∧
    (Pircha .hever .avnoSakinoUmasao .darkoLelechUlehazik ∧
      Feature.darkoLelechUlehazik ∉ features .bor) := by decide

end BavaKama.Avot
