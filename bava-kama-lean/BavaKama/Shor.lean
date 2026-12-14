import BavaKama.Basic

/-!
# The ox: tam and mu'ad (Mishnah 1:4, 2:1–2:5, 3:9)

> חמשה תמין וחמשה מועדין. הבהמה אינה מועדת לא ליגח ולא ליגוף ולא לישוך ולא לרבוץ ולא
> לבעוט. השן מועדת לאכול את הראוי לה, הרגל מועדת לשבר בדרך הלוכה ... מה בין תם למועד?
> אלא שהתם משלם חצי נזק מגופו, ומועד משלם נזק שלם מן העלייה. (Mishnah 1:4)

An animal is *tam* (not forewarned) for the five keren-type acts and pays half the loss,
and only out of the animal's own body. It is *mu'ad* (forewarned) from the start for
eating (שן) and walking (רגל), which are exempt in the public domain. Pebbles kicked up
while walking (צרורות) pay half.
-/

namespace BavaKama.Shor

/-- The ways an animal does damage. -/
inductive Act where
  /-- נוגח: gores. -/
  | nogeach
  /-- נוגף: pushes. -/
  | nogef
  /-- נושך: bites. -/
  | noshech
  /-- רובץ: lies down on something. -/
  | rovetz
  /-- בועט: kicks. -/
  | boet
  /-- שן: eats what is fit for it. -/
  | shen
  /-- רגל: breaks things in the course of walking. -/
  | regel
  /-- צרורות: pebbles flung from under its feet as it walks. -/
  | tzroros
  deriving DecidableEq, Repr

/-- The keren family: acts out of the animal's ordinary way. -/
def Act.isKeren : Act → Bool
  | .nogeach | .nogef | .noshech | .rovetz | .boet => true
  | _ => false

/-- The five acts an animal is not presumed to do (Mishnah 1:4). -/
def fiveTam : List Act := [.nogeach, .nogef, .noshech, .rovetz, .boet]

/-- The Mishnah's list of five is exactly the keren family. -/
theorem fiveTam_iff_keren (a : Act) : a ∈ fiveTam ↔ a.isKeren = true := by
  cases a <;> decide

/-- Whether the animal has been forewarned for this kind of act. -/
inductive Status where
  | tam
  | muad
  deriving DecidableEq, Repr

/-- The two opinions in Mishnah 2:5 about keren in the victim's domain. -/
inductive Opinion where
  | chachamim
  | rabbiTarfon
  deriving DecidableEq, Repr

/-- Keren: a mu'ad pays in full; a tam pays half, except that R. Tarfon has it pay in full
in the victim's domain (Mishnah 2:5; see `BavaKama.KalVachomer`). -/
def kerenMeasure (op : Opinion) (st : Status) (dom : Domain) : Measure :=
  match st with
  | .muad => .nezekShalem
  | .tam =>
    match dom with
    | .reshutHarabim => .chatziNezek
    | .reshutHanizak =>
      match op with
      | .chachamim => .chatziNezek
      | .rabbiTarfon => .nezekShalem

/-- Eating and walking: exempt in the public domain, full in the victim's (Mishnah 2:2;
R. Tarfon's argument in 2:5 takes both as given). -/
def shenRegelMeasure (dom : Domain) : Measure :=
  match dom with
  | .reshutHarabim => .patur
  | .reshutHanizak => .nezekShalem

/-- Pebbles: half (Mishnah 2:1); and, being a kind of walking (תולדה דרגל, per the Gemara),
exempt in the public domain. -/
def tzrorosMeasure (dom : Domain) : Measure :=
  match dom with
  | .reshutHarabim => .patur
  | .reshutHanizak => .chatziNezek

/-- The measure of liability. For eating and walking the status is ignored: they are
mu'ad from the start. -/
def measure (op : Opinion) (act : Act) (st : Status) (dom : Domain) : Measure :=
  match act with
  | .nogeach | .nogef | .noshech | .rovetz | .boet => kerenMeasure op st dom
  | .shen | .regel => shenRegelMeasure dom
  | .tzroros => tzrorosMeasure dom

/-- Eating and walking are exempt in the public domain (Mishnah 2:2, 2:5), on every view. -/
theorem shen_regel_patur_bireshut_harabim (op : Opinion) (st : Status) :
    measure op .shen st .reshutHarabim = .patur ∧ measure op .regel st .reshutHarabim = .patur := by
  cases op <;> cases st <;> decide

/-- Kicking and pebbles pay half (Mishnah 2:1). -/
theorem boet_tzroros_chatzi_nezek (op : Opinion) :
    measure op .boet .tam .reshutHanizak ≤ .nezekShalem ∧
    measure op .tzroros .tam .reshutHanizak = .chatziNezek := by
  cases op <;> decide

/-- Forewarning never makes a ruling more lenient. -/
theorem measure_mono_status (op : Opinion) (act : Act) (dom : Domain) :
    measure op act .tam dom ≤ measure op act .muad dom := by
  cases op <;> cases act <;> cases dom <;> decide

/-- The victim's own domain is never more lenient than the public one. -/
theorem measure_mono_domain (op : Opinion) (act : Act) (st : Status) :
    measure op act st .reshutHarabim ≤ measure op act st .reshutHanizak := by
  cases op <;> cases act <;> cases st <;> decide

/-- On the sages' view, a tam never pays in full. -/
theorem tam_never_full (act : Act) (h : act.isKeren = true) (dom : Domain) :
    measure .chachamim act .tam dom = .chatziNezek := by
  cases act <;> cases dom <;> simp_all [Act.isKeren, measure, kerenMeasure]

/-! ## Payment -/

/-- One case of damage by an animal. -/
structure Case where
  act : Act
  status : Status
  dom : Domain
  /-- The injured party's loss: the value before, less what is left (such as the carcass,
  which stays with the injured party). -/
  loss : Zuz
  /-- Value of the animal that did the damage: a tam pays only out of its body (מגופו). -/
  damagerValue : Zuz
  /-- What the animal enjoyed, when it ate in the public domain (משלם מה שנהנית). -/
  benefit : Zuz := 0

/-- What the owner pays. -/
def payment (op : Opinion) (c : Case) : Zuz :=
  if c.act = .shen ∧ c.dom = .reshutHarabim then c.benefit
  else
    let owed := (measure op c.act c.status c.dom).fraction * c.loss
    if c.act.isKeren = true ∧ c.status = .tam then min owed c.damagerValue else owed

/-- התם משלם חצי נזק מגופו: a tam pays at most half the loss (on the sages' view), and
never more than the animal is worth, on either view. -/
theorem tam_pays_half_from_body (op : Opinion) (c : Case) (hk : c.act.isKeren = true)
    (ht : c.status = .tam) (hl : 0 ≤ c.loss) :
    payment .chachamim c ≤ c.loss / 2 ∧ payment op c ≤ c.damagerValue := by
  obtain ⟨act, status, dom, loss, v, b⟩ := c
  simp only at hk ht hl
  subst ht
  cases act <;> simp [Act.isKeren] at hk <;> cases dom <;> cases op <;>
    simp [payment, measure, kerenMeasure, Act.isKeren, Measure.fraction] <;> grind

/-- ומועד משלם נזק שלם מן העלייה: a mu'ad pays the whole loss, however much that exceeds
the animal's own value. -/
theorem muad_pays_full (op : Opinion) (c : Case) (hk : c.act.isKeren = true)
    (hm : c.status = .muad) : payment op c = c.loss := by
  obtain ⟨act, status, dom, loss, v, b⟩ := c
  simp only at hk hm
  subst hm
  cases act <;> simp [Act.isKeren] at hk <;> cases dom <;> cases op <;>
    simp [payment, measure, kerenMeasure, Act.isKeren, Measure.fraction]

/-- An animal that ate in the public domain pays only what it enjoyed (Mishnah 2:2). -/
theorem shen_bireshut_harabim_pays_benefit (op : Opinion) (c : Case) (hs : c.act = .shen)
    (hd : c.dom = .reshutHarabim) : payment op c = c.benefit := by
  simp [payment, hs, hd]

/-! ## Mishnah 3:9: the ox worth a maneh -/

/-- A tam ox worth `a` gored, in the public domain, an ox worth `g` whose carcass is worth `c`. -/
def goring (a g c : Zuz) : Case :=
  { act := .nogeach, status := .tam, dom := .reshutHarabim,
    loss := g - c, damagerValue := a }

/-- שור שוה מנה שנגח שור שוה מאתים, ואין הנבלה יפה כלום — נוטל את השור: half the loss is
100, which is all the goring ox is worth, so the injured party takes the ox. -/
theorem mishnah_3_9_maneh : payment .chachamim (goring 100 200 0) = 100 := by
  simp [payment, goring, measure, kerenMeasure, Act.isKeren, Measure.fraction]; grind

/-- שור שוה מאתים שנגח שור שוה מאתים, ואין הנבלה יפה כלום: the injured party gets 100, half
the live ox ("sell the live ox and divide its price"). -/
theorem mishnah_3_9_matayim : payment .chachamim (goring 200 200 0) = 100 := by
  simp [payment, goring, measure, kerenMeasure, Act.isKeren, Measure.fraction]; grind

/-- ...והנבלה יפה חמשים זוז — שזה נוטל חצי החי וחצי המת, וזה נוטל חצי החי וחצי המת: each owner
ends with half the live ox (100) and half the carcass (25). -/
theorem mishnah_3_9_chamishim :
    let p := payment .chachamim (goring 200 200 50)
    p = 75 ∧ 50 + p = 200 / 2 + 50 / 2 ∧ 200 - p = 200 / 2 + 50 / 2 := by
  simp [payment, goring, measure, kerenMeasure, Act.isKeren, Measure.fraction]; grind

/-- What the injured party holds after payment: the carcass plus the payment. -/
def victimHoldings (a g c : Zuz) : Zuz := c + payment .chachamim (goring a g c)

/-- Exodus 21:35 read as a procedure: "they shall sell the live ox and divide its price,
and the dead one too they shall divide". -/
def sellAndDivide (a c : Zuz) : Zuz := a / 2 + c / 2

/-- Why both R. Meir and R. Yehuda read the verse as speaking of two oxen of equal value:
for any goring ox with some value and any carcass, dividing as the verse says gives the
same result as the half-damage rule exactly when the two oxen were worth the same. -/
theorem sell_and_divide_iff_equal_value (a g c : Zuz) (ha : 0 < a) (hc : 0 ≤ c)
    (hcg : c ≤ g) : victimHoldings a g c = sellAndDivide a c ↔ a = g := by
  simp only [victimHoldings, sellAndDivide, payment, goring, measure, kerenMeasure, Act.isKeren,
    Measure.fraction]
  simp
  rw [Rat.min_def]
  constructor
  · intro h
    split at h <;> grind
  · intro h
    subst h
    split <;> grind

/-! ## Mishnah 2:4: becoming mu'ad -/

/-- Drop repeated entries. -/
def dedup : List Nat → List Nat
  | [] => []
  | x :: xs => if x ∈ xs then dedup xs else x :: dedup xs

theorem dedup_length_le : ∀ l : List Nat, (dedup l).length ≤ l.length
  | [] => by simp [dedup]
  | x :: xs => by
    have := dedup_length_le xs
    unfold dedup
    split <;> simp <;> omega

/-- R. Meir (as the Gemara 23b–24a explains the Mishnah): mu'ad once three gorings are
attested, even on one day. The list holds the day of each attested goring. -/
def muadRabbiMeir (days : List Nat) : Bool := 3 ≤ days.length

/-- R. Yehuda: mu'ad once gorings are attested on three different days. -/
def muadRabbiYehuda (days : List Nat) : Bool := 3 ≤ (dedup days).length

/-- Whatever is mu'ad for R. Yehuda is mu'ad for R. Meir. -/
theorem muad_rabbiYehuda_imp_rabbiMeir (days : List Nat) :
    muadRabbiYehuda days = true → muadRabbiMeir days = true := by
  simp [muadRabbiYehuda, muadRabbiMeir]
  have := dedup_length_le days
  omega

/-- Three gorings on one day: mu'ad for R. Meir, still tam for R. Yehuda. -/
theorem three_gorings_one_day :
    muadRabbiMeir [7, 7, 7] = true ∧ muadRabbiYehuda [7, 7, 7] = false := by decide

/-! ## Mishnah 1:4: wild animals -/

/-- הזאב והארי והדוב והנמר והברדלס והנחש — הרי אלו מועדין. -/
inductive Chayah where
  | zeev | ari | dov | namer | bardelas | nachash
  deriving DecidableEq, Repr

/-- The first opinion: all six are mu'ad. -/
def chayahMuadTannaKamma (_ : Chayah) (_tame : Bool) : Bool := true

/-- R. Eliezer: בזמן שהן בני תרבות אינן מועדין, והנחש מועד לעולם. -/
def chayahMuadRabbiEliezer (c : Chayah) (tame : Bool) : Bool := c == .nachash || !tame

/-- The snake is mu'ad on both views, tame or not. -/
theorem nachash_muad_leolam (tame : Bool) :
    chayahMuadTannaKamma .nachash tame = true ∧ chayahMuadRabbiEliezer .nachash tame = true := by
  cases tame <;> decide

/-- The views differ only over a tame animal other than the snake. -/
theorem chayah_dispute (c : Chayah) (tame : Bool) :
    chayahMuadTannaKamma c tame ≠ chayahMuadRabbiEliezer c tame ↔ c ≠ .nachash ∧ tame = true := by
  cases c <;> cases tame <;> decide

end BavaKama.Shor
