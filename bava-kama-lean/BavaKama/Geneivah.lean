import BavaKama.Basic

/-!
# Theft: double payment, and four and five (Mishnah 7:1–7:4)

> מרובה מדת תשלומי כפל ממדת תשלומי ארבעה וחמשה, שמדת תשלומי כפל נוהגת בין בדבר שיש בו
> רוח חיים ובין בדבר שאין בו רוח חיים, ומדת תשלומי ארבעה וחמשה אינה נוהגת אלא בשור ושה
> בלבד ... אין הגונב אחר הגנב משלם תשלומי כפל, ולא הטובח ולא המוכר אחר הגנב משלם תשלומי
> ארבעה וחמשה. (Mishnah 7:1)

The Mishnah's opening sentence is a theorem about the payment rule, and is proved here
as one (`merubah_midat_tashlumei_kefel`).
-/

namespace BavaKama.Geneivah

/-- What was stolen. -/
inductive Item where
  | shor
  | seh
  | otherAnimal
  | inanimate
  deriving DecidableEq, Repr

def Item.hasRuachChayim : Item → Bool
  | .inanimate => false
  | _ => true

/-- The facts of one theft. -/
structure Theft where
  item : Item
  /-- Taken stealthily, by a thief (גנב), rather than openly by a robber (גזלן). -/
  stealthily : Bool := true
  /-- The theft is proven by two witnesses rather than by his own admission. -/
  theftByWitnesses : Bool := true
  /-- He stole it from another thief. -/
  fromAThief : Bool := false
  /-- He then slaughtered or sold it. -/
  slaughteredOrSold : Bool := false
  /-- The slaughter or sale is proven by witnesses rather than by his own admission. -/
  saleByWitnesses : Bool := true
  deriving Repr

/-- The multiple of the value he pays, the stolen value itself included. -/
def multiple (t : Theft) : Nat :=
  if !t.stealthily then 1
  else if !t.theftByWitnesses then 1
  else if t.fromAThief then 1
  else if t.slaughteredOrSold && t.saleByWitnesses then
    match t.item with
    | .shor => 5
    | .seh => 4
    | .otherAnimal | .inanimate => 2
  else 2

/-- The fine beyond the stolen value (קנס). -/
def fine (t : Theft) : Nat := multiple t - 1

/-- מרובה מדת תשלומי כפל ממדת תשלומי ארבעה וחמשה: double payment reaches every kind of
item, living or not; four and five only an ox or a sheep; and there are items that double
payment reaches and four and five never does. -/
theorem merubah_midat_tashlumei_kefel :
    (∀ i : Item, ∃ t : Theft, t.item = i ∧ multiple t = 2) ∧
    (∀ t : Theft, 4 ≤ multiple t → t.item = .shor ∨ t.item = .seh) ∧
    (∃ i : Item, i.hasRuachChayim = false ∧ ∀ t : Theft, t.item = i → multiple t < 4) := by
  refine ⟨fun i => ⟨{ item := i }, rfl, by cases i <;> rfl⟩, ?_, ?_⟩
  · intro t h
    obtain ⟨item, st, tw, ft, ss, sw⟩ := t
    cases item <;> cases st <;> cases tw <;> cases ft <;> cases ss <;> cases sw <;>
      simp_all [multiple]
  · refine ⟨.inanimate, rfl, ?_⟩
    intro t ht
    obtain ⟨item, st, tw, ft, ss, sw⟩ := t
    simp at ht
    subst ht
    cases st <;> cases tw <;> cases ft <;> cases ss <;> cases sw <;> simp [multiple]

/-- An ox pays five and a sheep four, when theft and slaughter are both proven. -/
theorem arbaah_vachamishah :
    multiple { item := .shor, slaughteredOrSold := true } = 5 ∧
    multiple { item := .seh, slaughteredOrSold := true } = 4 := by decide

/-- אין הגונב אחר הגנב משלם תשלומי כפל: whatever else happened. -/
theorem thief_after_thief (t : Theft) (hs : t.stealthily = true) (h : t.fromAThief = true) :
    multiple t = 1 := by
  simp [multiple, hs, h]

/-- מודה בקנס פטור: one who admits a theft no witness proved pays no fine. -/
theorem modeh_bikenas_patur (t : Theft) (h : t.theftByWitnesses = false) : fine t = 0 := by
  simp [fine, multiple, h]

/-- גנב על פי שנים, וטבח ומכר על פי עצמו — משלם תשלומי כפל ואינו משלם תשלומי ארבעה וחמשה. -/
theorem sale_by_admission_pays_double (i : Item) :
    multiple { item := i, slaughteredOrSold := true, saleByWitnesses := false } = 2 := by
  cases i <;> decide

/-- A robber returns what he took and pays no fine. -/
theorem gazlan_pays_no_fine (t : Theft) (h : t.stealthily = false) : fine t = 0 := by
  simp [fine, multiple, h]

end BavaKama.Geneivah
