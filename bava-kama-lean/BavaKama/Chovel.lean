import BavaKama.Basic

/-!
# Personal injury (Mishnah 2:6, 8:1, 8:4)

> החובל בחבירו חייב עליו משום חמשה דברים: בנזק, בצער, בריפוי, בשבת, ובבשת. (Mishnah 8:1)

> חרש שוטה וקטן פגיעתן רעה: החובל בהן חייב, והן שחבלו באחרים פטורין. העבד והאשה פגיעתן רעה:
> החובל בהן חייב, והן שחבלו באחרים פטורין, אבל משלמין לאחר זמן: נתגרשה האשה, נשתחרר העבד —
> חייבין לשלם. (Mishnah 8:4)
-/

namespace BavaKama.Chovel

/-- The five heads of payment. -/
structure Claim where
  /-- נזק: loss of value. -/
  nezek : Zuz
  /-- צער: pain. -/
  tzaar : Zuz
  /-- ריפוי: healing. -/
  ripui : Zuz
  /-- שבת: lost work. -/
  shevet : Zuz
  /-- בשת: shame. -/
  boshet : Zuz

/-- What is owed. Shame only when he meant it: נפל מן הגג והזיק ובייש — חייב על הנזק ופטור על
הבשת ... אינו חייב על הבשת עד שיהא מתכוין (Mishnah 8:1). The Gemara draws further
distinctions for accidents; those are not modeled. -/
def owed (c : Claim) (intended : Bool) : Zuz :=
  c.nezek + c.tzaar + c.ripui + c.shevet + (if intended then c.boshet else 0)

/-- Parties, by legal capacity. -/
inductive Person where
  /-- A free adult of sound mind. -/
  | bar_daat
  | cheresh
  | shoteh
  | katan
  | eved
  | ishah
  deriving DecidableEq, Repr

/-- פגיעתן רעה: "meeting them is bad": the injurer pays, they do not. -/
def Person.pegiatanRaah : Person → Bool
  | .bar_daat => false
  | _ => true

/-- When the injurer pays. -/
inductive When where
  | now
  /-- once the slave is freed or the wife divorced -/
  | later
  | never
  deriving DecidableEq, Repr

def whenPays : Person → When
  | .bar_daat => .now
  | .eved | .ishah => .later
  | .cheresh | .shoteh | .katan => .never

/-- The ruling: when the injurer pays, and how much. The victim's capacity is an argument
on purpose: the theorems show it never matters. -/
def ruling (injurer _victim : Person) (c : Claim) (intended : Bool) : When × Zuz :=
  (whenPays injurer, owed c intended)

/-- החובל בהן חייב: a competent adult who injures anyone pays now, in full. -/
theorem hachovel_bahen_chayav (victim : Person) (c : Claim) (intended : Bool) :
    ruling .bar_daat victim c intended = (.now, owed c intended) := rfl

/-- והן שחבלו באחרים פטורין: a deaf-mute, a person without capacity, or a minor never pays. -/
theorem hen_shechavlu_peturin (injurer victim : Person) (c : Claim) (intended : Bool)
    (h : injurer = .cheresh ∨ injurer = .shoteh ∨ injurer = .katan) :
    (ruling injurer victim c intended).1 = .never := by
  rcases h with rfl | rfl | rfl <;> rfl

/-- אבל משלמין לאחר זמן: a slave or a wife pays once freed or divorced. -/
theorem eved_ishah_meshalmin_leachar_zman (victim : Person) (c : Claim) (intended : Bool) :
    (ruling .eved victim c intended).1 = .later ∧ (ruling .ishah victim c intended).1 = .later :=
  ⟨rfl, rfl⟩

/-- Exactly those whose meeting is bad escape paying now. -/
theorem pegiatanRaah_iff_not_now (p : Person) : p.pegiatanRaah = true ↔ whenPays p ≠ .now := by
  cases p <;> decide

/-- Every head of a claim is an amount of money, so none is negative. -/
def Claim.Valid (c : Claim) : Prop :=
  0 ≤ c.nezek ∧ 0 ≤ c.tzaar ∧ 0 ≤ c.ripui ∧ 0 ≤ c.shevet ∧ 0 ≤ c.boshet

/-- אדם מועד לעולם, בין שוגג בין מזיד (Mishnah 2:6): a person pays the full loss whether or
not he meant it. -/
theorem adam_muad_leolam (c : Claim) (hv : c.Valid) (intended : Bool) :
    c.nezek ≤ owed c intended := by
  obtain ⟨_, h1, h2, h3, h4⟩ := hv
  cases intended <;> simp [owed] <;> grind

/-- The difference intent makes is exactly the shame. -/
theorem intent_adds_only_boshet (c : Claim) : owed c true - owed c false = c.boshet := by
  simp [owed]; grind

end BavaKama.Chovel
