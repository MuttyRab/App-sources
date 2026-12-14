import BavaKama.Consistency
import BavaKama.Shor

/-!
# Contradictions in the Mishnah of Bava Kamma

Each section takes rulings of the Mishnah that clash when read literally, as universal
statements. It proves that no decision of the cases satisfies them together
(`literal_contradiction` and its variants), then states them as the Gemara qualifies them
and proves that the qualified rulings are consistent, by exhibiting a decision that satisfies
them all.

What Lean checks here is the logic: given the rulings as encoded, they do or do not
contradict each other. Whether the encoding is a fair reading of the Mishnah is a matter of
reading the text; every ruling below quotes the words it encodes. Where a resolution is this
project's and not the Gemara's, it says so.

The Hebrew is the Mishnah's (Kehati's text, from Sefaria). Page references to the Bavli were
checked against the text of those pages.
-/

namespace BavaKama.Contradictions

open BavaKama Shor

/-! ## 1. The burden of proof (3:11) against splitting a doubt (5:1). Gemara 46a. -/

namespace Safek

/-- The doubtful claims the Mishnah rules on. -/
inductive Case where
  /-- 3:11: זה אומר שורך הזיק, וזה אומר לא כי אלא בסלע לקה. -/
  | whichOx
  /-- 3:11: the large ox did it, or the small one. -/
  | largeOrSmall
  /-- 3:11: the mu'ad did it, or the tam. -/
  | muadOrTam
  /-- 5:1: the calf found beside the gored cow: born before the goring, or because of it? -/
  | calf
  deriving DecidableEq, Repr

/-- The share of the doubtful amount the claimant collects: none (`patur`) or half
(`chatziNezek`). -/
abbrev Share := Measure

/-- 3:11, as a rule for every doubt: המוציא מחברו עליו הראיה. Without proof, the claimant
collects nothing of what is in doubt. -/
def burdenOfProof : Ruling Case Share := fun f => ∀ c, f c = .patur

/-- 5:1: משלם חצי נזק לפרה ורביע נזק לולד. The cow's half is certain; of the calf's half,
which is in doubt, he collects half: a quarter. -/
def calfQuarter : Ruling Case Share := fun f => f .calf = .chatziNezek

theorem literal_contradiction : ¬ Consistent [burdenOfProof, calfQuarter] :=
  not_consistent_of (r₁ := burdenOfProof) (r₂ := calfQuarter) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h : f .calf = .patur := h₁ .calf
      simp only [calfQuarter] at h₂
      rw [h] at h₂
      cases h₂

/-- The Gemara (46a), Rav Yehuda in Shmuel's name: 5:1 is Sumchus, who holds ממון המוטל
בספק חולקין. The Sages hold the burden of proof, of which they say: זה כלל גדול בדין. -/
inductive Voice where
  | chachamim
  | sumchus
  deriving DecidableEq, Repr

def sages : Ruling (Voice × Case) Share := fun f => ∀ c, f (.chachamim, c) = .patur

def sumchus : Ruling (Voice × Case) Share := fun f => f (.sumchus, .calf) = .chatziNezek

def resolvedDecision : Voice × Case → Share
  | (.chachamim, _) => .patur
  | (.sumchus, _) => .chatziNezek

theorem resolved_consistent : Consistent [sages, sumchus] :=
  ⟨resolvedDecision, by simp [sages, sumchus, resolvedDecision]⟩

end Safek

/-! ## 2. The ox that damages in the victim's domain: mu'ad (1:4) or half (2:5). Gemara 15b. -/

namespace ShorHamazik

/-- Who says it. -/
inductive Voice where
  /-- The anonymous text: 1:4 lists ושור המזיק ברשות הניזק among the mu'ad, who pay in full.
  2:5 opens by defining that ox as one that gored, pushed, bit, lay down or kicked. -/
  | stam
  | chachamim
  | rabbiTarfon
  deriving DecidableEq, Repr

/-- 1:4: the ox that damages in the victim's domain is mu'ad: full damages. -/
def stam14 : Ruling Voice Measure := fun f => f .stam = .nezekShalem

/-- 2:5: וחכמים אומרים חצי נזק. -/
def sages25 : Ruling Voice Measure := fun f => f .chachamim = .chatziNezek

/-- 2:5: רבי טרפון אומר נזק שלם. -/
def tarfon25 : Ruling Voice Measure := fun f => f .rabbiTarfon = .nezekShalem

/-- The usual presumption that an anonymous mishnah states the Sages' view. -/
def stamIsSages : Ruling Voice Measure := fun f => f .stam = f .chachamim

theorem literal_contradiction : ¬ Consistent [stam14, sages25, tarfon25, stamIsSages] := by
  rintro ⟨f, hf⟩
  have h₁ : f .stam = .nezekShalem := hf stam14 (by simp)
  have h₂ : f .chachamim = .chatziNezek := hf sages25 (by simp)
  have h₄ : f .stam = f .chachamim := hf stamIsSages (by simp)
  rw [h₁, h₂] at h₄
  cases h₄

/-- Shmuel (15b): רישא רבנן וסיפא רבי טרפון. This clause of 1:4 is R. Tarfon's. The Gemara
offers other answers too: the whole mishnah is R. Tarfon's, or (Ravina) the text is
abbreviated (חסורי מחסרא). -/
def stamIsTarfon : Ruling Voice Measure := fun f => f .stam = f .rabbiTarfon

theorem shmuel_consistent : Consistent [stam14, sages25, tarfon25, stamIsTarfon] :=
  ⟨fun | .chachamim => .chatziNezek | _ => .nezekShalem,
   by simp [stam14, sages25, tarfon25, stamIsTarfon]⟩

end ShorHamazik

/-! ## 3. Counts the Mishnah announces -/

namespace Counts

/-- 1:1: ארבעה אבות נזיקין: השור והבור והמבעה וההבער. -/
inductive Av where
  | shor | bor | maveh | hever
  deriving DecidableEq, Repr

def avot : List Av := [.shor, .bor, .maveh, .hever]

theorem arbaah_avot : avot.length = 4 := rfl

/-- 1:4: חמשה תמין: the ox is not mu'ad to gore, push, bite, lie down or kick. -/
def tamin : List Act := [.nogeach, .nogef, .noshech, .rovetz, .boet]

theorem chamishah_tamin : tamin.length = 5 := rfl

/-- Everything 1:4 goes on to call mu'ad. -/
inductive Muad where
  | shen | regel | shorHamuad | shorHamazikBireshutHanizak | adam
  | zeev | ari | dov | namer | bardelas | nachash
  deriving DecidableEq, Repr

def muadin : List Muad :=
  [.shen, .regel, .shorHamuad, .shorHamazikBireshutHanizak, .adam,
   .zeev, .ari, .dov, .namer, .bardelas, .nachash]

/-- 1:4 announces חמשה מועדין and names eleven. The Gemara (16a) asks ותו ליכא? והאיכא
הזאב... and Ravina answers that the text is abbreviated (חסורי מחסרא). -/
theorem chamishah_muadin_names_eleven : muadin.length = 11 ∧ muadin.length ≠ 5 := by
  decide

/-- The first five named are the five the count refers to. -/
theorem first_five : (muadin.take 5).length = 5 := rfl

/-- 8:1: חייב עליו משום חמשה דברים: בנזק, בצער, בריפוי, בשבת ובבשת. -/
inductive Head where
  | nezek | tzaar | ripui | shevet | boshet
  deriving DecidableEq, Repr

def heads : List Head := [.nezek, .tzaar, .ripui, .shevet, .boshet]

theorem chamishah_devarim : heads.length = 5 := rfl

end Counts

/-! ## 4. "The only difference between tam and mu'ad" (1:4) against 4:5 and 4:3. Gemara 15a. -/

namespace MahBein

/-- The situations in which tam and mu'ad are compared. -/
inductive Case where
  /-- An Israelite's ox gores an Israelite's ox. -/
  | goresOx
  /-- An ox kills a person: the payment is kofer (4:5). -/
  | killsPerson
  /-- A gentile's ox gores an Israelite's ox (4:3). -/
  | gentilesOx
  deriving DecidableEq, Repr

/-- 1:4: מה בין תם למועד? אלא שהתם משלם חצי נזק מגופו, והמועד משלם נזק שלם מן העליה.
Read as a universal: wherever they are compared, the tam pays half and the mu'ad full. -/
def onlyDifference : Ruling (Status × Case) Measure :=
  fun f => ∀ c, f (.tam, c) = .chatziNezek ∧ f (.muad, c) = .nezekShalem

/-- 4:5: מועד משלם כופר, ותם פטור מן הכופר. -/
def kofer45 : Ruling (Status × Case) Measure :=
  fun f => f (.tam, .killsPerson) = .patur ∧ f (.muad, .killsPerson) = .nezekShalem

/-- 4:3: ושל נכרי שנגח לשור של ישראל, בין תם בין מועד, משלם נזק שלם. -/
def gentile43 : Ruling (Status × Case) Measure :=
  fun f => f (.tam, .gentilesOx) = .nezekShalem ∧ f (.muad, .gentilesOx) = .nezekShalem

theorem clash_with_kofer : ¬ Consistent [onlyDifference, kofer45] :=
  not_consistent_of (r₁ := onlyDifference) (r₂ := kofer45) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h := (h₁ .killsPerson).1
      rw [h₂.1] at h
      cases h

theorem clash_with_gentile : ¬ Consistent [onlyDifference, gentile43] :=
  not_consistent_of (r₁ := onlyDifference) (r₂ := gentile43) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h := (h₁ .gentilesOx).1
      rw [h₂.1] at h
      cases h

/-- The Gemara (15a) asks what 1:4 left out, answers שייר חצי כופר, and rejects that: 1:4
is R. Yosei HaGelili, who holds that a tam pays half kofer, so kofer too follows the half and
the full. 4:5 is the Sages. For the gentile's ox, the Gemara (38a) gives a separate verse
(ראה ויתר גוים), so 1:4's rule is about Israelites' oxen. -/
inductive Voice where
  | rabbiYosiHaglili
  | chachamim
  deriving DecidableEq, Repr

def onlyDifferenceRYG : Ruling (Voice × Status × Case) Measure :=
  fun f => ∀ c, c ≠ .gentilesOx →
    f (.rabbiYosiHaglili, .tam, c) = .chatziNezek ∧ f (.rabbiYosiHaglili, .muad, c) = .nezekShalem

def kofer45Sages : Ruling (Voice × Status × Case) Measure :=
  fun f => f (.chachamim, .tam, .killsPerson) = .patur ∧
    f (.chachamim, .muad, .killsPerson) = .nezekShalem

def gentile43All : Ruling (Voice × Status × Case) Measure :=
  fun f => ∀ v s, f (v, s, .gentilesOx) = .nezekShalem

def resolvedDecision : Voice × Status × Case → Measure
  | (_, _, .gentilesOx) => .nezekShalem
  | (.chachamim, .tam, .killsPerson) => .patur
  | (_, .tam, _) => .chatziNezek
  | (_, .muad, _) => .nezekShalem

theorem resolved_consistent : Consistent [onlyDifferenceRYG, kofer45Sages, gentile43All] := by
  refine ⟨resolvedDecision, ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, ?_, ?_⟩
  · intro c hc
    cases c <;> simp_all [resolvedDecision]
  · simp [kofer45Sages, resolvedDecision]
  · intro v s
    cases v <;> cases s <;> rfl

end MahBein

/-! ## 5. "From the best of his land" (1:1, 1:2) against "a tam pays from its body" (1:4).
Gemara 4a. -/

namespace Meitav

inductive Source where
  /-- מיטב הארץ: from the best of the owner's land. -/
  | meitavHaaretz
  /-- מגופו: only from the body of the ox that did the damage. -/
  | gufo
  deriving DecidableEq, Repr

/-- 1:1 and 1:2 close: וכשהזיק חב המזיק לשלם תשלומי נזק במיטב הארץ. -/
def meitav : Ruling Status Source := fun f => ∀ s, f s = .meitavHaaretz

/-- 1:4: התם משלם חצי נזק מגופו. -/
def tamMigufo : Ruling Status Source := fun f => f .tam = .gufo

theorem literal_contradiction : ¬ Consistent [meitav, tamMigufo] :=
  not_consistent_of (r₁ := meitav) (r₂ := tamMigufo) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h : f .tam = .meitavHaaretz := h₁ .tam
      simp only [tamMigufo] at h₂
      rw [h] at h₂
      cases h₂

/-- The Gemara (4a): the tanna of 1:1 speaks of what is mu'ad from the outset; for Rav, the
ox there is a mu'ad one. -/
def meitavMuad : Ruling Status Source := fun f => f .muad = .meitavHaaretz

theorem resolved_consistent : Consistent [meitavMuad, tamMigufo] :=
  ⟨fun | .tam => .gufo | .muad => .meitavHaaretz, by simp [meitavMuad, tamMigufo]⟩

end Meitav

/-! ## 6. "In every place" (1:2) against eating in the public domain (2:2).
Not addressed in the Gemara pages read (9b–10a, 13b–14a). The commentators answer it from the
text: Melekhet Shlomo reports that R. Yehosef deleted the words "ובכל מקום" and found them
missing "in all the books", and the Kaufmann manuscript lacks them. Without them, 1:2 claims
nothing about the public domain and there is no clash. The reading below, that 1:2's place
clause is qualified by chapter 2, also removes it. -/

namespace BechalMakom

inductive Damager where
  | keren | shen | regel | bor | esh
  deriving DecidableEq, Repr

/-- 1:2: ובכל מקום, חוץ מרשות המיוחדת למזיק, ורשות הניזק והמזיק. The public domain is not
among the exceptions. -/
def everywhere : Ruling (Damager × Domain) Bool := fun f => ∀ d, f (d, .reshutHarabim) = true

/-- 2:2: במה דברים אמורים? ברשות הניזק; אבל ברשות הרבים — פטור. -/
def shenPublic : Ruling (Damager × Domain) Bool := fun f => f (.shen, .reshutHarabim) = false

/-- 2:5, the premise both sides share: שהקל על השן ועל הרגל ברשות הרבים, שהוא פטור. -/
def regelPublic : Ruling (Damager × Domain) Bool := fun f => f (.regel, .reshutHarabim) = false

theorem literal_contradiction : ¬ Consistent [everywhere, shenPublic] :=
  not_consistent_of (r₁ := everywhere) (r₂ := shenPublic) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h := h₁ .shen
      simp only [shenPublic] at h₂
      rw [h] at h₂
      cases h₂

/-- A reading that removes the clash while keeping the words: 1:2's place clause is qualified
by chapter 2 for eating and walking (cf. Bartenura and Tosafot Yom Tov on 1:2, citing Rashi
13b: eating and walking need "בשדה אחר"). -/
def everywhereButShenRegel : Ruling (Damager × Domain) Bool :=
  fun f => ∀ d, d ≠ .shen → d ≠ .regel → f (d, .reshutHarabim) = true

theorem resolved_consistent : Consistent [everywhereButShenRegel, shenPublic, regelPublic] := by
  refine ⟨fun | (.shen, _) => false | (.regel, _) => false | _ => true, ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, rfl, rfl⟩
  intro d h₁ h₂
  cases d <;> simp_all

end BechalMakom

/-! ## 7. "A person is always mu'ad" (2:6) against the cases where a person is exempt -/

namespace AdamMuad

/-- Cases where a person damaged, as the Mishnah rules on them. -/
inductive Case where
  /-- 2:6: סימא את עין חברו. -/
  | blindedEye
  /-- 2:6: ושבר את הכלים. -/
  | brokeVessels
  /-- 2:6: בין ער בין ישן. -/
  | asleep
  /-- 3:1: ובא אחר ונתקל בה ושברה — פטור. -/
  | trippedOnJug
  /-- 3:5: זה בא בחביתו וזה בא בקורתו... פטור. -/
  | beamAndBarrel
  /-- 3:6: שניהם רצים והזיקו זה את זה — שניהם פטורין. -/
  | bothRunning
  /-- 8:5: המכה אביו ואמו ועשה בהן חבורה — פטור מכלן. -/
  | woundedParent
  /-- 8:5: והחובל בחברו בשבת — פטור מכלן. -/
  | woundedOnShabbat
  /-- 8:7: שבר את כדי, על מנת לפטור — פטור. -/
  | brokeWithWaiver
  deriving DecidableEq, Repr

/-- 2:6, read as a universal: אדם מועד לעולם... משלם נזק שלם. -/
def adamMuadLeolam : Ruling Case Measure := fun f => ∀ c, f c = .nezekShalem

/-- The Mishnah's exemptions. -/
def exempt (c : Case) : Ruling Case Measure := fun f => f c = .patur

def exemptions : List (Ruling Case Measure) :=
  [exempt .trippedOnJug, exempt .beamAndBarrel, exempt .bothRunning, exempt .woundedParent,
   exempt .woundedOnShabbat, exempt .brokeWithWaiver]

/-- Each exemption, alone, contradicts 2:6 read as a universal. -/
theorem clash (c : Case) : ¬ Consistent [adamMuadLeolam, exempt c] :=
  not_consistent_of (r₁ := adamMuadLeolam) (r₂ := exempt c) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h := h₁ c
      simp only [exempt] at h₂
      rw [h] at h₂
      cases h₂

/-- The exemptions do not clash with each other. -/
theorem exemptions_consistent : Consistent exemptions :=
  ⟨fun _ => .patur, by simp [exemptions, exempt]⟩

/-- 2:6 as the cases require it: a person never pays half. When he is liable he pays in full,
awake or asleep, by accident or on purpose; when he is exempt, it is for a reason that 2:6 does
not address. The Gemara gives the reasons: 27b (R. Abba in R. Ulla's name, אין דרכן של בני
אדם להתבונן בדרכים); the Mishnah's own reason in 3:5 (שלזה רשות להלך ולזה רשות להלך); 32a
(R. Yochanan: running at dusk on Friday is permitted); 8:5's own reason (נדון בנפשו); 8:7's
waiver. -/
def neverHalf : Ruling Case Measure := fun f => ∀ c, f c ≠ .chatziNezek

def liable26 : Ruling Case Measure := fun f =>
  f .blindedEye = .nezekShalem ∧ f .brokeVessels = .nezekShalem ∧ f .asleep = .nezekShalem

def resolvedDecision : Case → Measure
  | .blindedEye | .brokeVessels | .asleep => .nezekShalem
  | _ => .patur

theorem resolved_consistent : Consistent (neverHalf :: liable26 :: exemptions) := by
  refine ⟨resolvedDecision, ?_⟩
  simp only [exemptions, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, ?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · intro c; cases c <;> simp [resolvedDecision]
  · exact ⟨rfl, rfl, rfl⟩

end AdamMuad

/-! ## 8. Kofer for a death in a pit (5:3) against "a tam is exempt from kofer" (4:5).
Gemara 48b; on 4:6, 44a–b. -/

namespace KoferBabor

/-- How the ox killed. -/
inductive How where
  | intended
  /-- Without intending to kill a person: 4:6's ox that fell on a person, 5:3's that fell
  into the pit. -/
  | unintended
  deriving DecidableEq, Repr

/-- 4:5: ותם פטור מן הכופר. -/
def tamNoKofer : Ruling (Status × How) Bool := fun f => ∀ h, f (.tam, h) = false

/-- 5:3: נפל לבורו... היה אביו או בנו לתוכו — משלם את הכופר. The ox's status is not stated;
read literally, it holds of any ox. -/
def pitKofer : Ruling (Status × How) Bool := fun f => ∀ s, f (s, .unintended) = true

theorem literal_contradiction : ¬ Consistent [tamNoKofer, pitKofer] :=
  not_consistent_of (r₁ := tamNoKofer) (r₂ := pitKofer) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h := h₂ .tam
      rw [h₁ .unintended] at h
      cases h

/-- The baraita the Gemara cites (44b): מועד בכוונה — חייב במיתה ובכופר. מועד שלא בכוונה —
חייב בכופר ופטור ממיתה. תם בכוונה — חייב במיתה ופטור מכופר. תם שלא בכוונה — פטור מזה ומזה.
This is the kofer column. It supports Shmuel's reading of 4:6 (44a): פטור ממיתה וחייב
בכופר. Rav reads 4:6 as exempt from both. -/
def baraita : Ruling (Status × How) Bool := fun f =>
  f (.muad, .intended) = true ∧ f (.muad, .unintended) = true ∧
  f (.tam, .intended) = false ∧ f (.tam, .unintended) = false

/-- Rav (48b): במועד ליפול על בני אדם בבורות עסקינן. 5:3 speaks of a mu'ad ox. -/
def pitKoferMuad : Ruling (Status × How) Bool := fun f => f (.muad, .unintended) = true

theorem resolved_consistent : Consistent [tamNoKofer, pitKoferMuad, baraita] :=
  ⟨fun | (.tam, _) => false | (.muad, _) => true,
   by simp [tamNoKofer, pitKoferMuad, baraita]⟩

end KoferBabor

/-! ## 9. The ox of a deaf-mute, an imbecile or a minor (4:4). Gemara 39a: הא גופא קשיא. -/

namespace Apotropos

/-- Whether the court appoints a guardian, so as to collect from the owners' property, for an
ox of this status. The Gemara reads both clauses this way. -/
abbrev Decision := Status → Bool

/-- 4:4: ושל חרש שוטה וקטן שנגח שור של פקח — פטור. The Gemara: אלמא אין מעמידין אפוטרופוס
לתם. -/
def exempt44 : Ruling Status Bool := fun f => f .tam = false

/-- 4:4: שור של חרש שוטה וקטן שנגח — בית דין מעמידין להן אפוטרופוס. An ox that has gored is a
tam until shown otherwise. The Gemara: אלמא מעמידין להם אפוטרופוס לתם. -/
def guardian44 : Ruling Status Bool := fun f => f .tam = true

theorem literal_contradiction : ¬ Consistent [exempt44, guardian44] :=
  not_consistent_of (r₁ := exempt44) (r₂ := guardian44) (by simp) (by simp)
    fun f h₁ h₂ => by
      simp only [exempt44, guardian44] at h₁ h₂
      rw [h₁] at h₂
      cases h₂

/-- Rava (39a): ואם הוחזקו נגחנין — מעמידין להם אפוטרופוס... ומשוינן להו מועד. The guardian is
for an ox made mu'ad, which then pays from the best property. -/
def guardianMuad : Ruling Status Bool := fun f => f .muad = true

theorem resolved_consistent : Consistent [exempt44, guardianMuad] :=
  ⟨fun | .tam => false | .muad => true, by simp [exempt44, guardianMuad]⟩

end Apotropos

/-! ## 10. "An ox pays only for the damage" (8:2) against kofer and the thirty sela'im (4:5).
Not addressed in the Gemara pages read (87a). Bartenura on 8:2 grounds "only the damage" in
"איש בעמיתו — ולא שור בעמיתו", which concerns the payments for an injury; so 8:2 compares
injuries, as modelled here. -/

namespace RakNezek

inductive Payment where
  | nezek | tzaar | ripui | shevet | boshet | demeiVeladot
  /-- 4:5: מועד משלם כופר. -/
  | kofer
  /-- 4:5: נגח עבד או אמה — נותן שלשים סלעים. -/
  | shloshimSelaim
  deriving DecidableEq, Repr

/-- 8:2: ושור אינו משלם אלא נזק. -/
def onlyNezek : Ruling Payment Bool := fun f => ∀ p, p ≠ .nezek → f p = false

/-- 4:5, for a mu'ad ox that kills. -/
def deathPayments : Ruling Payment Bool := fun f => f .kofer = true ∧ f .shloshimSelaim = true

theorem literal_contradiction : ¬ Consistent [onlyNezek, deathPayments] :=
  not_consistent_of (r₁ := onlyNezek) (r₂ := deathPayments) (by simp) (by simp)
    fun f h₁ h₂ => by
      have h := h₁ .kofer (by decide)
      rw [h₂.1] at h
      cases h

/-- 8:2 compares injuries (the five heads of 8:1, and payment for the unborn), not deaths. -/
def isInjuryPayment : Payment → Bool
  | .kofer | .shloshimSelaim => false
  | _ => true

def onlyNezekForInjury : Ruling Payment Bool :=
  fun f => ∀ p, isInjuryPayment p = true → p ≠ .nezek → f p = false

theorem resolved_consistent : Consistent [onlyNezekForInjury, deathPayments] := by
  refine ⟨fun | .nezek | .kofer | .shloshimSelaim => true | _ => false, ?_⟩
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, rfl, rfl⟩
  intro p h₁ h₂
  cases p <;> simp_all [isInjuryPayment]

end RakNezek

/-! ## 11. "All robbers pay as at the time of the robbery" (9:1) against "here is yours before
you" (9:2, 10:5). For land, Gemara 117b. For 9:2, Bartenura and Tosafot Yom Tov on 9:1–9:2: the
robber pays the old value only where the object changed (שינוי קונה, from "אשר גזל", Lev 5:23,
through the Gemara at 66a–67a); an unchanged object is returned. -/

namespace KeshaatHagezelah

inductive Case where
  /-- 9:1: הגוזל עצים ועשאן כלים. -/
  | woodIntoVessels
  /-- 9:1: גזל פרה ונתעברה אצלו וילדה. -/
  | cowCalvedWithHim
  /-- 9:2: גזל בהמה והזקינה. -/
  | animalAged
  /-- 9:2: מטבע ונסדק. -/
  | coinCracked
  /-- 9:2: פרות והרקיבו. -/
  | fruitRotted
  /-- 9:2: מטבע ונפסל. -/
  | coinWithdrawn
  /-- 9:2: תרומה ונטמאת. -/
  | terumahDefiled
  /-- 9:2: חמץ ועבר עליו הפסח. -/
  | chametzAfterPesach
  /-- 9:2: בהמה ונעבדה בה עבירה. -/
  | animalUsedForSin
  /-- 10:5: הגוזל שדה מחברו... שטפה נהר. -/
  | fieldFlooded
  deriving DecidableEq, Repr

inductive Remedy where
  /-- משלם כשעת הגזלה. -/
  | paysValueAtRobbery
  /-- אומר לו: הרי שלך לפניך. -/
  | returnsAsIs
  deriving DecidableEq, Repr

/-- 9:1: זה הכלל: כל הגזלנים משלמין כשעת הגזלה. -/
def haKlal : Ruling Case Remedy := fun f => ∀ c, f c = .paysValueAtRobbery

def returnsAsIs (c : Case) : Ruling Case Remedy := fun f => f c = .returnsAsIs

theorem clash_9_2 : ¬ Consistent [haKlal, returnsAsIs .coinWithdrawn] :=
  not_consistent_of (r₁ := haKlal) (r₂ := returnsAsIs .coinWithdrawn) (by simp) (by simp)
    fun f h₁ h₂ => by
      simp only [returnsAsIs] at h₂
      rw [h₁] at h₂
      cases h₂

theorem clash_10_5 : ¬ Consistent [haKlal, returnsAsIs .fieldFlooded] :=
  not_consistent_of (r₁ := haKlal) (r₂ := returnsAsIs .fieldFlooded) (by simp) (by simp)
    fun f h₁ h₂ => by
      simp only [returnsAsIs] at h₂
      rw [h₁] at h₂
      cases h₂

/-- Land: the Gemara (117b) limits robbery and its payments to movables (כלל ופרט וכלל). -/
def Case.movable : Case → Bool
  | .fieldFlooded => false
  | _ => true

/-- The object itself changed. In each 9:2 case where the robber pays, it did; in each where
he returns it, it is whole and lost value only through its legal status. This reading is the
project's, drawn from 9:2's own pairs (a coin cracked / withdrawn; fruit rotted / terumah
defiled). -/
def Case.changedItself : Case → Bool
  | .woodIntoVessels | .cowCalvedWithHim | .animalAged | .coinCracked | .fruitRotted => true
  | _ => false

def haKlalQualified : Ruling Case Remedy :=
  fun f => ∀ c, c.movable = true → c.changedItself = true → f c = .paysValueAtRobbery

/-- Everything the two chapters rule on. -/
def mishnahRulings : List (Ruling Case Remedy) :=
  [fun f => f .woodIntoVessels = .paysValueAtRobbery,
   fun f => f .cowCalvedWithHim = .paysValueAtRobbery,
   fun f => f .animalAged = .paysValueAtRobbery,
   fun f => f .coinCracked = .paysValueAtRobbery,
   fun f => f .fruitRotted = .paysValueAtRobbery,
   returnsAsIs .coinWithdrawn, returnsAsIs .terumahDefiled, returnsAsIs .chametzAfterPesach,
   returnsAsIs .animalUsedForSin, returnsAsIs .fieldFlooded]

def resolvedDecision (c : Case) : Remedy :=
  if c.movable && c.changedItself then .paysValueAtRobbery else .returnsAsIs

theorem resolved_consistent : Consistent (haKlalQualified :: mishnahRulings) := by
  refine ⟨resolvedDecision, ?_⟩
  simp only [mishnahRulings, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp,
    forall_eq]
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  intro c h₁ h₂
  simp [resolvedDecision, h₁, h₂]

end KeshaatHagezelah

/-! ## 12. Blinding one's own slave: liable (3:10) or exempt from everything (8:5) -/

namespace EvedKenaani

/-- One case: a man knocked out the eye of his own Canaanite slave. -/
inductive Obligation where
  /-- The five payments of 8:1. -/
  | fivePayments
  /-- Setting the slave free (Exodus 21:26–27). -/
  | emancipation
  deriving DecidableEq, Repr

/-- Read with one sense of liability, the two clash. 3:10: והוא שסימא את עין עבדו... חייב.
Rambam on 3:10: "חייב" means the slave goes free, as the verse says; Bartenura and Tiferet
Yisrael agree. That is the two-obligation reading below. -/
def liable310 : Ruling Unit Bool := fun f => f () = true

/-- 8:5: והחובל בעבד כנעני שלו — פטור מכלן. -/
def exempt85 : Ruling Unit Bool := fun f => f () = false

theorem literal_contradiction : ¬ Consistent [liable310, exempt85] :=
  not_consistent_of (r₁ := liable310) (r₂ := exempt85) (by simp) (by simp)
    fun f h₁ h₂ => by
      simp only [liable310, exempt85] at h₁ h₂
      rw [h₁] at h₂
      cases h₂

/-- The two words name different obligations: 3:10's חייב is to set the slave free, 8:5's
פטור is from the five payments. -/
def resolved : List (Ruling Obligation Bool) :=
  [fun f => f .emancipation = true, fun f => f .fivePayments = false]

theorem resolved_consistent : Consistent resolved :=
  ⟨fun | .emancipation => true | .fivePayments => false, by simp [resolved]⟩

end EvedKenaani

/-! ## 13. "Your fellow's ox" (4:3): the Gemara's own dilemma (38a)

4:3 exempts an Israelite whose ox gores a consecrated ox, and a consecrated ox that gores an
Israelite's, from the word רעהו. For gentiles it rules asymmetrically: an Israelite's ox that
gores a gentile's is exempt, a gentile's that gores an Israelite's pays in full. The Gemara
(38a) objects: ממה נפשך: if רעהו is precise, the gentile's ox should be exempt too; if not,
the Israelite's should be liable. It then grounds the ruling in a different verse. -/

namespace Reiehu

/-- Liability that follows from the word רעהו alone. If the word is precise, only a fellow
Israelite's ox is protected and only a fellow's ox is liable; if not, every ox is. -/
def byReiehu (precise : Bool) (damagerIsraelite victimIsraelite : Bool) : Bool :=
  !precise || (damagerIsraelite && victimIsraelite)

/-- No single reading of רעהו yields both gentile rulings of 4:3. -/
theorem mimah_nafshach :
    ¬ ∃ precise, byReiehu precise true false = false ∧ byReiehu precise false true = true := by
  decide

/-- The consecrated-ox rulings do follow from the precise reading: neither side is a fellow
Israelite's ox, so both are exempt. -/
theorem hekdesh_follows : byReiehu true true false = false ∧ byReiehu true false true = false := by
  decide

end Reiehu

/-! ## 14. R. Yehuda on a guarded ox (4:9): the one place a mu'ad pays less than a tam.
Gemara 45b. -/

namespace Shemirah

/-- Everywhere else in the tractate, a mu'ad pays at least what a tam pays in the same
circumstances (`Shor.measure_mono_status` proves it of the payment table). -/
def muadNoLighter : Ruling Status Measure := fun f => f .tam ≤ f .muad

/-- 4:9: קשרו בעליו במוסרה ונעל בפניו כראוי, ויצא והזיק... רבי יהודה אומר: תם חייב ומועד
פטור. The tam pays its half; the mu'ad pays nothing. -/
def rabbiYehuda : Ruling Status Measure := fun f => f .tam = .chatziNezek ∧ f .muad = .patur

theorem literal_breaks_order : ¬ Consistent [muadNoLighter, rabbiYehuda] :=
  not_consistent_of (r₁ := muadNoLighter) (r₂ := rabbiYehuda) (by simp) (by simp)
    fun f h₁ h₂ => by
      simp only [muadNoLighter] at h₁
      rw [h₂.1, h₂.2] at h₁
      exact absurd h₁ (by decide)

/-- Rav Adda bar Ahava (45b): לא פטר רבי יהודה אלא צד העדאה שבו, אבל צד תמות במקומה עומדת.
The guarded mu'ad is exempt only from the half it pays for being mu'ad; it still pays a
tam's half. -/
def ravAdda : Ruling Status Measure :=
  fun f => f .tam = .chatziNezek ∧ f .muad = .chatziNezek

theorem ravAdda_consistent : Consistent [muadNoLighter, ravAdda] :=
  ⟨fun _ => .chatziNezek, by simp [muadNoLighter, ravAdda]; decide⟩

/-- R. Meir in the same mishnah: אחד תם ואחד מועד חייב, each at its own rate. -/
def rabbiMeir : Ruling Status Measure :=
  fun f => f .tam = .chatziNezek ∧ f .muad = .nezekShalem

theorem rabbiMeir_consistent : Consistent [muadNoLighter, rabbiMeir] :=
  ⟨fun | .tam => .chatziNezek | .muad => .nezekShalem,
   by simp [muadNoLighter, rabbiMeir]; decide⟩

end Shemirah

end BavaKama.Contradictions
