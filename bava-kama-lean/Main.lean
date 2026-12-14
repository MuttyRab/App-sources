import BavaKama

/-!
Runs the encoded rules on the cases the Mishnah itself gives, and prints the rulings.
The theorems in the library prove these rulings; this program just computes them.
-/

open BavaKama

def showRat (q : Rat) : String :=
  if q.den = 1 then toString q.num else s!"{q.num}/{q.den}"

def showMeasure : Measure → String
  | .patur => "exempt"
  | .chatziNezek => "half"
  | .nezekShalem => "full"

def showDomain : Domain → String
  | .reshutHarabim => "public domain"
  | .reshutHanizak => "victim's domain"

def yesNo (b : Bool) : String := if b then "yes" else "no"

def showFeature : Avot.Feature → String
  | .ruachChayim => "alive"
  | .darkoLelechUlehazik => "moves and does damage of itself"
  | .hanaahLehezeko => "enjoys the damage"
  | .hezekoMatzui => "its damage is common"
  | .techilatAsiyatoLenezek => "a hazard from the moment it is made"
  | .darkanLehazik => "its way is to do damage"
  | .shmiratanAlecha => "yours to guard"

def avot : List (String × List Avot.Damager × Avot.Damager) :=
  [ ("walking (shor) from eating (mav'eh)", [.maveh], .shor),
    ("eating (mav'eh) from walking (shor)", [.shor], .maveh),
    ("fire from walking + eating", [.shor, .maveh], .hever),
    ("pit from walking + eating + fire", [.shor, .maveh, .hever], .bor),
    ("stone on the roof from the pit", [.bor], .avnoSakinoUmasao),
    ("stone on the roof from fire", [.hever], .avnoSakinoUmasao),
    ("stone on the roof from pit + fire", [.bor, .hever], .avnoSakinoUmasao) ]

def main : IO Unit := do
  IO.println "Bava Kama, run through Lean 4"
  IO.println ""
  IO.println "Mishnah 1:1 and Gemara 6a: can one damager be learned from others?"
  for (label, srcs, d) in avot do
    IO.println s!"  {label}: {yesNo (decide (Avot.Derivable srcs d))}"
  let shared := (Avot.commonFeatures [.shor, .bor, .maveh, .hever]).map showFeature
  IO.println s!"  what all four share: {", ".intercalate shared}"
  IO.println ""
  IO.println "Mishnah 1:4, 2:1-2:5: share of the loss paid (sages / R. Tarfon)"
  let acts : List (String × Shor.Act) :=
    [("goring, tam", .nogeach), ("eating", .shen), ("walking", .regel), ("pebbles", .tzroros)]
  for (label, act) in acts do
    for dom in [Domain.reshutHarabim, .reshutHanizak] do
      let a := showMeasure (Shor.measure .chachamim act .tam dom)
      let b := showMeasure (Shor.measure .rabbiTarfon act .tam dom)
      IO.println s!"  {label}, {showDomain dom}: {a} / {b}"
  IO.println s!"  goring, mu'ad, anywhere: {showMeasure (Shor.measure .chachamim .nogeach .muad .reshutHarabim)}"
  IO.println ""
  IO.println "Mishnah 3:9: a tam ox gores in the public domain"
  for (a, g, c) in [((100 : Rat), (200 : Rat), (0 : Rat)), (200, 200, 0), (200, 200, 50)] do
    let p := Shor.payment .chachamim (Shor.goring a g c)
    IO.println s!"  ox worth {showRat a} gores ox worth {showRat g}, carcass {showRat c}: pays {showRat p}; injured party ends with {showRat (c + p)}, owner with {showRat (a - p)}"
  IO.println ""
  IO.println "Mishnah 2:5: kal va-chomer and dayo (share of the loss / days)"
  let k := KalVachomer.kerenBireshutHanizak
  IO.println s!"  keren in the victim's domain: sages {showRat k.chachamim}, R. Tarfon {showRat k.rabbiTarfon}"
  IO.println s!"  Miriam, each reading the verse his own way: sages {showRat KalVachomer.miriamChachamim.chachamim}, R. Tarfon {showRat KalVachomer.miriamTarfon.rabbiTarfon}"
  IO.println s!"  Miriam, R. Tarfon's rule with the sages' reading: {showRat KalVachomer.miriamChachamim.rabbiTarfon} days"
  IO.println s!"  keren from regel, sages: dayo capped at keren (K) {showRat KalVachomer.readingK.chachamim}, at regel (S) {showRat KalVachomer.readingS.chachamim}"
  IO.println ""
  IO.println "Mishnah 2:4: three gorings on one day"
  IO.println s!"  mu'ad for R. Meir: {yesNo (Shor.muadRabbiMeir [7, 7, 7])}; for R. Yehuda: {yesNo (Shor.muadRabbiYehuda [7, 7, 7])}"
  IO.println ""
  IO.println "Mishnah 7:1-7:4: multiple of the value a thief pays"
  let thefts : List (String × Geneivah.Theft) :=
    [ ("a vessel", { item := .inanimate }),
      ("an ox, slaughtered", { item := .shor, slaughteredOrSold := true }),
      ("a sheep, sold", { item := .seh, slaughteredOrSold := true }),
      ("an ox, slaughter only by his admission",
        { item := .shor, slaughteredOrSold := true, saleByWitnesses := false }),
      ("an ox, theft only by his admission", { item := .shor, theftByWitnesses := false }),
      ("from another thief", { item := .shor, fromAThief := true }),
      ("by open robbery", { item := .shor, stealthily := false }) ]
  for (label, t) in thefts do
    IO.println s!"  {label}: {Geneivah.multiple t}x"
  IO.println ""
  IO.println "Mishnah 5:5-5:6 (a person: Gemara 54a): an ox falls into a pit"
  for depth in [9, 10] do
    IO.println s!"  {depth} handbreadths deep, ox dies: liable {yesNo (Bor.liableForDeath .shor depth)}"
  IO.println s!"  a person dies: liable {yesNo (Bor.liableForDeath .adam 20)}; vessels break: liable {yesNo (Bor.liableForDeath .kelim 20)}"
  IO.println ""
  IO.println "Mishnah 3:8: a mu'ad did 60 to a tam, the tam did 100 to it (positive: the mu'ad's owner pays)"
  IO.println s!"  the Mishnah's rule (Rashi): {showRat (Arguments.Mutar.mishnahRule 1 (1 / 2) 60 100)}; each pays his own rate, then set off: {showRat (Arguments.Mutar.setOffDebts 1 (1 / 2) 60 100)}"
  IO.println ""
  IO.println "Mishnah 4:1, R. Shimon: shares in an ox worth 200 after each goring"
  for shares in [Arguments.NagachArbaah.afterOne, Arguments.NagachArbaah.afterTwo, Arguments.NagachArbaah.afterThree] do
    IO.println s!"  {shares.map showRat}"

