import BavaKama.Basic

/-!
# The pit and fire (Mishnah 5:5–5:7, 6:4–6:5)
-/

namespace BavaKama.Bor

/-- What fell into the pit. -/
inductive Victim where
  | shor
  | chamor
  /-- Any other domestic animal: אחד שור ואחד כל בהמה לנפילת הבור. -/
  | behemah
  | adam
  | kelim
  deriving DecidableEq, Repr

/-- The pit's owner is liable when an animal dies in a pit deep enough to kill: ten
handbreadths (Mishnah 5:5). Not for vessels: חייב על הבהמה ופטור על הכלים (Mishnah 5:6). Not
for a person: the Mishnah does not say so; the Gemara (54a) learns both exemptions from the
verse: שור ולא אדם, חמור ולא כלים. -/
def liableForDeath : Victim → Nat → Bool
  | .adam, _ => false
  | .kelim, _ => false
  | _, depth => 10 ≤ depth

/-- An animal that was only injured: liable even when the pit is shallower than ten. -/
def liableForAnimalInjury (_depth : Nat) : Bool := true

/-- היה פחות מעשרה טפחים ונפל לתוכו שור או חמור ומת — פטור, ואם הוזק בו — חייב. -/
theorem less_than_ten (depth : Nat) (h : depth < 10) :
    liableForDeath .shor depth = false ∧ liableForAnimalInjury depth = true := by
  simp [liableForDeath, liableForAnimalInjury]; omega

/-- שור ולא אדם, חמור ולא כלים: however deep the pit. -/
theorem shor_velo_adam_chamor_velo_kelim (depth : Nat) :
    liableForDeath .adam depth = false ∧ liableForDeath .kelim depth = false := by
  simp [liableForDeath]

/-- A deeper pit is never more lenient. -/
theorem liableForDeath_mono (v : Victim) {d d' : Nat} (h : d ≤ d')
    (hl : liableForDeath v d = true) : liableForDeath v d' = true := by
  cases v <;> simp_all [liableForDeath] <;> omega

end BavaKama.Bor

namespace BavaKama.Esh

/-- Whom the fire was sent by. -/
inductive Agent where
  /-- A competent adult. -/
  | pikeach
  /-- חרש שוטה וקטן: a deaf-mute, a person without legal capacity, or a minor. -/
  | chereshShotehKatan
  deriving DecidableEq, Repr

/-- Who pays in court. -/
inductive Payer where
  | sender
  | agent
  | noOne
  deriving DecidableEq, Repr

/-- השולח את הבערה ביד חרש שוטה וקטן — פטור בדיני אדם וחייב בדיני שמים. שלח ביד פקח — הפקח
חייב (Mishnah 6:4). Liability "by the laws of Heaven" is outside a court's reach and is
not modeled. -/
def courtPayer : Agent → Payer
  | .chereshShotehKatan => .noOne
  | .pikeach => .agent

/-- The sender never pays in court, whomever he sent. -/
theorem sender_never_pays_in_court (a : Agent) : courtPayer a ≠ .sender := by
  cases a <;> decide

/-- The two opinions on hidden goods (טמון) burned in a stack. -/
inductive Opinion where
  | chachamim
  | rabbiYehuda
  deriving DecidableEq, Repr

/-- המדליק את הגדיש והיו בו כלים ודלקו — רבי יהודה אומר: ישלם מה שבתוכו, וחכמים אומרים:
אינו משלם אלא גדיש של חטין או של שעורים (Mishnah 6:5). `asGrain` is what the stack would
be worth if the space the goods took were wheat or barley. -/
def stackPayment (op : Opinion) (stackValue goodsValue asGrain : Zuz) : Zuz :=
  match op with
  | .rabbiYehuda => stackValue + goodsValue
  | .chachamim => asGrain

/-- When the hidden goods are worth more than the grain they displaced, R. Yehuda's
ruling is the stricter. -/
theorem rabbiYehuda_stricter (stackValue goodsValue asGrain : Zuz)
    (h : asGrain ≤ stackValue + goodsValue) :
    stackPayment .chachamim stackValue goodsValue asGrain ≤
      stackPayment .rabbiYehuda stackValue goodsValue asGrain := by
  simpa [stackPayment] using h

end BavaKama.Esh
