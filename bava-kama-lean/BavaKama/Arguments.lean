import BavaKama.Basic

/-!
# The Mishnah's arguments and arithmetic

Where the Mishnah argues, counts or computes, this module checks the step: that the numbers
come out as stated, that a reductio follows from its premise, that a recursion ends, and that
one principle accounts for a run of rulings. Two findings need a premise the Mishnah does not
state (3:8 and 4:1 for R. Meir), and one number fits only one of the two animals its case
covers (7:3).
-/

namespace BavaKama.Arguments

/-! ## 3:8: paying "on the excess" (משלמים במותר)

> שני שורים תמים שחבלו זה את זה — משלמים במותר חצי נזק... אחד תם ואחד מועד: מועד בתם —
> משלם במותר נזק שלם; תם במועד — משלם במותר חצי נזק.

Rashi (33a): שמין מה הזיקו של זה יותר על נזקיו של זה, ובאותו מותר משלם מי שהזיק יותר את
החצי. The damages are set off first, and the one whose ox did more damage pays his own rate on
the excess.

The other way to combine 1:4's rates is to apply each owner's rate to the damage his own ox
did and then set off the two debts. The two ways agree when the oxen have the same status,
which is every case of two tams or two mu'ads. With one tam and one mu'ad they differ, and
the direction of payment can reverse. The Gemara (33a) turns at once to R. Akiva and does not
take this up. Later commentators were not checked. -/

namespace Mutar

/-- What A pays B under 3:8 as Rashi reads it, where `rA` and `rB` are the rates (½ for a
tam, 1 for a mu'ad) and `dA` and `dB` the damage each ox did. A negative amount means B pays
A. -/
def mishnahRule (rA rB dA dB : Rat) : Rat :=
  if dB ≤ dA then rA * (dA - dB) else -(rB * (dB - dA))

/-- Each owner's rate on his own ox's damage, then set off. -/
def setOffDebts (rA rB dA dB : Rat) : Rat := rA * dA - rB * dB

/-- How far apart the two are: by the gap in the rates, times the smaller damage. -/
theorem gap (rA rB dA dB : Rat) (h : dB ≤ dA) :
    setOffDebts rA rB dA dB - mishnahRule rA rB dA dB = (rA - rB) * dB := by
  simp only [setOffDebts, mishnahRule, h, ↓reduceIte]
  grind

/-- With equal rates (two tams, or two mu'ads), the two agree. -/
theorem agree_same_rate (r dA dB : Rat) : setOffDebts r r dA dB = mishnahRule r r dA dB := by
  unfold setOffDebts mishnahRule
  split <;> grind

/-- A mu'ad ox (A) did 60 zuz of damage to a tam (B), which did 100 to it. Under the
Mishnah's rule B's owner pays 20 (half of the excess of 40). Setting off the debts, A's owner
owes 60 and B's owes 50, so A's owner pays 10. The payer changes. -/
theorem payer_reverses :
    mishnahRule 1 (1 / 2) 60 100 = -20 ∧ setOffDebts 1 (1 / 2) 60 100 = 10 := by
  simp only [mishnahRule, setOffDebts]
  constructor
  · have h : ¬ ((100 : Rat) ≤ 60) := by grind
    simp only [h, ↓reduceIte]; grind
  · grind

end Mutar

/-! ## 4:1: an ox that gored several oxen in turn -/

namespace NagachArbaah

/-- R. Shimon, as the Gemara reads him (36a–b), treats each victim as becoming a partner in
the goring ox for his claim. A new claim is taken from the ox, and everyone already holding a
share bears it in proportion. Shares are in zuz; the owner starts with the whole ox. -/
def gore (shares : List Rat) (claim : Rat) : List Rat :=
  shares.map (fun s => s * (shares.sum - claim) / shares.sum) ++ [claim]

/-- An ox worth two hundred, goring three oxen worth two hundred whose carcasses are worth
nothing. A tam pays half: a claim of a hundred (a maneh) each time. -/
def afterOne : List Rat := gore [200] 100
def afterTwo : List Rat := gore afterOne 100
def afterThree : List Rat := gore afterTwo 100

/-- זה נוטל מנה וזה נוטל מנה. -/
theorem first : afterOne = [100, 100] := by
  simp [afterOne, gore]; grind

/-- האחרון נוטל מנה, ושלפניו — זה נוטל חמשים זוז וזה נוטל חמשים זוז. -/
theorem second : afterTwo = [50, 50, 100] := by
  simp [afterTwo, afterOne, gore]; grind

/-- האחרון נוטל מנה, ושלפניו חמשים זוז, ושנים הראשונים דינר זהב: a gold dinar is
twenty-five silver ones, so the owner and the first victim hold twenty-five each. -/
theorem third : afterThree = [25, 25, 50, 100] := by
  simp [afterThree, afterTwo, afterOne, gore]; grind

/-- Paying claims in a given order from what is left of the ox. -/
def payInOrder : Rat → List Rat → List Rat
  | _, [] => []
  | v, c :: cs => min c v :: payInOrder (v - min c v) cs

/-- R. Meir: ישלם לאחרון שבהם, ואם יש בו מותר יחזיר לשלפניו... והאחרון אחרון נשכר. Claims
are paid newest first. -/
def rabbiMeir (oxValue : Rat) (claims : List Rat) : List Rat :=
  (payInOrder oxValue claims.reverse).reverse

/-- Creditors by date: the earliest claim first. -/
def creditorsByDate (oxValue : Rat) (claims : List Rat) : List Rat :=
  payInOrder oxValue claims

/-- With the same three claims, R. Meir pays the last two and not the first; ranking the
victims as creditors by date pays the first two and not the last. R. Meir's order needs a
premise the Mishnah does not state. Rava (36b) supplies one: each victim who has seized the ox
becomes a paid bailee of it, answerable for the next damage it does. -/
theorem rabbiMeir_not_creditors :
    rabbiMeir 200 [100, 100, 100] = [0, 100, 100] ∧
    creditorsByDate 200 [100, 100, 100] = [100, 100, 0] := by
  constructor
  · simp [rabbiMeir, payInOrder]; grind
  · simp [creditorsByDate, payInOrder]; grind

end NagachArbaah

/-! ## 5:4: Rabban Shimon ben Gamliel's reductio -/

namespace DemeiVeladot

/-- The first view: שמין את האשה כמה היא יפה עד שלא ילדה וכמה היא יפה משילדה. -/
def tannaKamma (beforeBirth afterBirth : Rat) : Rat := beforeBirth - afterBirth

/-- אם כן, משהאשה יולדת — משבחת! If a woman is worth at least as much after giving birth,
the first measure comes to nothing or less, though a loss was suffered. Given his premise, the
reductio is valid. -/
theorem reductio (beforeBirth afterBirth : Rat) (h : beforeBirth ≤ afterBirth) :
    tannaKamma beforeBirth afterBirth ≤ 0 := by
  unfold tannaKamma; grind

end DemeiVeladot

/-! ## 9:7: a fifth upon a fifth

> נתן לו את הקרן ונשבע לו על החומש — הרי זה משלם חומש על חומש, עד שיתמעט הקרן פחות משוה
> פרוטה.

Each false oath over the fifth makes it a new principal with a fifth of its own. Measured in
perutot, the n-th principal is `P / bⁿ` (with `b = 4` if the fifth is a quarter of the
principal, `b = 5` if it is a fifth), so the chain ends once `P < bⁿ`. -/

namespace ChomeshAlChomesh

/-- The chain ends, whatever the principal. -/
theorem ends (P b : Nat) (hb : 2 ≤ b) : ∃ n, P < b ^ n :=
  ⟨P, Nat.lt_pow_self (by omega)⟩

/-- It ends within `P` rounds. -/
theorem within (P b : Nat) (hb : 2 ≤ b) : P < b ^ P :=
  Nat.lt_pow_self (by omega)

end ChomeshAlChomesh

/-! ## 7:3: "payment of three"

> גנב על פי שנים, וטבח ומכר על פי שנים אחרים, אלו ואלו נמצאו זוממין — הראשונים משלמים
> תשלומי כפל, והאחרונים משלמין תשלומי שלשה.

The witnesses to the slaughter or sale pay what their testimony would have added beyond the
double payment: five less two for an ox, four less two for a sheep (7:1–7:2 cover both). -/

namespace TashlumeiShloshah

inductive Animal where
  | shor | seh
  deriving DecidableEq, Repr

/-- Exodus 21:37: חמשה בקר ישלם תחת השור, וארבע צאן תחת השה. -/
def fourOrFive : Animal → Nat
  | .shor => 5
  | .seh => 4

def addedBySlaughter (a : Animal) : Nat := fourOrFive a - 2

/-- "Three" fits an ox only; for a sheep it is two. -/
theorem shloshah_only_for_ox : addedBySlaughter .shor = 3 ∧ addedBySlaughter .seh = 2 := by
  decide

/-- שאם אין גנבה אין טביחה ואין מכירה. A liability that rests on the theft falls with it. -/
theorem no_theft_no_slaughter (theft slaughterLiability : Prop)
    (depends : slaughterLiability → theft) (h : ¬ theft) : ¬ slaughterLiability :=
  fun hs => h (depends hs)

end TashlumeiShloshah

/-! ## One principle across six mishnayot: no payment where the act is a capital crime

3:10 and 8:5 give the reason in words: מפני שהוא מתחייב בנפשו, מפני שהוא נדון בנפשו. The
check is whether that single principle accounts for every ruling of this kind in the
tractate. Which acts carry a death penalty in court is this project's input: labour on the
Sabbath, wounding a parent, killing a bound slave and slaughtering for idolatry do; selling
on the Sabbath, striking a parent without a wound and anything on Yom Kippur (a penalty of
karet) do not. -/

namespace KimLei

structure Case where
  source : String
  /-- The act that would make him pay carries a death penalty in court. -/
  capital : Bool
  /-- The Mishnah's ruling: he pays for it. -/
  pays : Bool
  deriving Repr

def cases : List Case :=
  [ ⟨"3:10 his ox set fire to a stack on the Sabbath", false, true⟩,
    ⟨"3:10 he set fire to a stack on the Sabbath", true, false⟩,
    ⟨"3:10 his ox wounded his father or mother", false, true⟩,
    ⟨"3:10 he wounded his father or mother", true, false⟩,
    ⟨"6:5 a kid bound to him, a slave beside it, burned", false, true⟩,
    ⟨"6:5 a slave bound to him, a kid beside it, burned", true, false⟩,
    ⟨"7:2 stole and sold on the Sabbath (four or five)", false, true⟩,
    ⟨"7:2 stole and sold for idolatry (four or five)", false, true⟩,
    ⟨"7:2 stole and slaughtered on Yom Kippur (four or five)", false, true⟩,
    ⟨"7:4 stole and slaughtered on the Sabbath (no four or five)", true, false⟩,
    ⟨"7:4 stole and slaughtered for idolatry (no four or five)", true, false⟩,
    ⟨"8:3 struck a parent without a wound", false, true⟩,
    ⟨"8:3 wounded another on Yom Kippur", false, true⟩,
    ⟨"8:5 wounded a parent", true, false⟩,
    ⟨"8:5 wounded another on the Sabbath", true, false⟩ ]

/-- Every one of the fifteen rulings: he pays exactly when the act is not capital. -/
theorem pays_iff_not_capital : ∀ c ∈ cases, c.pays = !c.capital := by
  decide

theorem fifteen : cases.length = 15 := rfl

end KimLei

/-! ## 7:2 against 7:4: whose animal was it when slaughtered?

The two lists look alike and rule oppositely: stealing from one's father, and consecrating.
The principle that sorts them: four or five is paid when, at the slaughter or sale, the animal
still belonged to the one it was stolen from. -/

namespace Baalut

structure Case where
  source : String
  /-- At the slaughter or sale, the animal still belonged to the victim. -/
  stillVictims : Bool
  /-- The Mishnah's ruling: four or five. -/
  paysFourOrFive : Bool
  deriving Repr

def cases : List Case :=
  [ ⟨"7:2 stole from his father, slaughtered and sold, then his father died", true, true⟩,
    ⟨"7:4 stole from his father, his father died, then slaughtered and sold", false, false⟩,
    ⟨"7:2 stole and slaughtered, then consecrated", true, true⟩,
    ⟨"7:4 stole and consecrated, then slaughtered and sold", false, false⟩ ]

theorem four_or_five_iff_still_victims : ∀ c ∈ cases, c.paysFourOrFive = c.stillVictims := by
  decide

end Baalut

/-! ## 9:6: when he must go after the one he robbed

> נתן לו את הקרן ולא נתן לו את החומש; מחל לו על הקרן ולא מחל לו על החומש; מחל לו על זה ועל
> זה חוץ מפחות משוה פרוטה בקרן — אינו צריך לילך אחריו. נתן לו את החומש ולא נתן לו את הקרן;
> מחל לו על החומש ולא מחל לו על הקרן; מחל לו על זה ועל זה חוץ משוה פרוטה בקרן — צריך לילך
> אחריו.

One rule decides all six: he must go after him exactly when at least a perutah of the
principal is still owed. Amounts are in half-perutot. -/

namespace Holech

structure Case where
  source : String
  /-- Principal still owed, in half-perutot. -/
  principalOwed : Nat
  /-- The Mishnah's ruling: he must go after him. -/
  mustGo : Bool
  deriving Repr

def cases : List Case :=
  [ ⟨"paid the principal, not the fifth", 0, false⟩,
    ⟨"principal waived, not the fifth", 0, false⟩,
    ⟨"both waived but less than a perutah of principal", 1, false⟩,
    ⟨"paid the fifth, not the principal", 20, true⟩,
    ⟨"fifth waived, not the principal", 20, true⟩,
    ⟨"both waived but a perutah of principal", 2, true⟩ ]

theorem mustGo_iff_perutah_of_principal :
    ∀ c ∈ cases, c.mustGo = decide (2 ≤ c.principalOwed) := by
  decide

end Holech

end BavaKama.Arguments
