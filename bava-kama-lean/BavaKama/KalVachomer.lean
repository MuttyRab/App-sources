import BavaKama.Shor

/-!
# Kal va-chomer and dayo (Mishnah 2:5, Gemara 25a)

> רשות הניזק — רבי טרפון אומר: נזק שלם, וחכמים אומרים: חצי נזק. אמר להם רבי טרפון: ומה
> במקום שהקל על השן ועל הרגל ברשות הרבים שהוא פטור, החמיר עליהן ברשות הניזק לשלם נזק שלם;
> מקום שהחמיר על הקרן ברשות הרבים לשלם חצי נזק, אינו דין שנחמיר עליה ברשות הניזק לשלם נזק
> שלם? אמרו לו: דיו לבא מן הדין להיות כנדון — מה ברשות הרבים חצי נזק, אף ברשות הניזק חצי נזק.

A tam that gores in the victim's own domain: R. Tarfon argues *a fortiori* for full
damages; the sages answer with *dayo*: a conclusion drawn from a case can be no stricter
than that case.

The Gemara (25a) learns dayo from Miriam (Numbers 12:14): had her father rebuked her she
would be shut out seven days, so a fortiori fourteen for the Divine rebuke, but dayo
leaves it at seven. It then asks how R. Tarfon can reject dayo, and answers that he holds
it too, except where applying it would defeat the argument, leaving it nothing to teach
(היכא דמפריך קל וחומר). Here that is the case: half damages in the victim's domain is
known without the argument, and dayo would bring the argument back down to exactly that.
-/

namespace BavaKama.KalVachomer

/-- An a-fortiori argument, reduced to the numbers that decide it. -/
structure Argument where
  /-- What the a-fortiori reasoning concludes on its own. -/
  conclusion : Rat
  /-- The measure of the case it is learned from: dayo caps the conclusion here. -/
  source : Rat
  /-- What is known without the argument (for instance from a verse). -/
  baseline : Rat

namespace Argument

/-- The conclusion once dayo is applied. -/
def withDayo (k : Argument) : Rat := min k.conclusion k.source

/-- Dayo would defeat the argument: after it, the argument teaches nothing beyond what was
known already. -/
def DayoDefeats (k : Argument) : Prop := k.withDayo ≤ k.baseline

instance (k : Argument) : Decidable k.DayoDefeats := by
  unfold DayoDefeats; infer_instance

/-- The sages: dayo always applies. -/
def chachamim (k : Argument) : Rat := max k.baseline k.withDayo

/-- R. Tarfon, as the Gemara explains him: dayo applies unless it would defeat the
argument. -/
def rabbiTarfon (k : Argument) : Rat :=
  if k.DayoDefeats then max k.baseline k.conclusion else max k.baseline k.withDayo

/-- R. Tarfon is never more lenient than the sages. -/
theorem chachamim_le_rabbiTarfon (k : Argument) : k.chachamim ≤ k.rabbiTarfon := by
  unfold chachamim rabbiTarfon
  by_cases h : k.DayoDefeats
  · simp [h, withDayo]; grind
  · simp [h]

/-- Where dayo leaves the argument something to teach, the two agree. -/
theorem agree_unless_dayo_defeats (k : Argument) (h : ¬ k.DayoDefeats) :
    k.chachamim = k.rabbiTarfon := by
  simp [chachamim, rabbiTarfon, h]

/-- So any disagreement between them is a case where dayo defeats the argument. -/
theorem dispute_only_where_dayo_defeats (k : Argument) (h : k.chachamim ≠ k.rabbiTarfon) :
    k.DayoDefeats :=
  Classical.byContradiction fun hd => h (agree_unless_dayo_defeats k hd)

/-- Dayo is a cap: the sages never conclude more than the source or the baseline. -/
theorem chachamim_capped (k : Argument) : k.chachamim ≤ max k.baseline k.source := by
  simp only [chachamim, withDayo]
  grind

end Argument

/-! ## R. Tarfon's square -/

/-- The table R. Tarfon reasons from, as shares of the loss:

| | public domain | victim's domain |
|---|---|---|
| eating, walking | exempt (0) | full (1) |
| keren (tam) | half (1/2) | ? |

The argument runs only if keren is the stricter of the two where they are compared (the
public domain). Its conclusion is then the least value for `?` that keeps the table
ordered: keren no more lenient than eating and walking in each place, and each damager no
more lenient in the victim's domain than in the public one. -/
def aFortiori (shenRegelPublic shenRegelPrivate kerenPublic : Rat) : Option Rat :=
  if shenRegelPublic ≤ kerenPublic then some (max shenRegelPrivate kerenPublic) else none

/-- The conclusion is the least value that keeps the table ordered. -/
theorem aFortiori_least {sp sv kp y : Rat} (h : aFortiori sp sv kp = some y) (x : Rat) :
    y ≤ x ↔ sv ≤ x ∧ kp ≤ x := by
  unfold aFortiori at h
  split at h
  · simp at h; subst h; grind
  · simp at h

/-- Read off from the table in `BavaKama.Shor`, the argument concludes full damages. -/
theorem kal_vachomer_concludes_full :
    aFortiori (Shor.shenRegelMeasure .reshutHarabim).fraction
        (Shor.shenRegelMeasure .reshutHanizak).fraction
        (Shor.kerenMeasure .chachamim .tam .reshutHarabim).fraction = some 1 := by
  simp [aFortiori, Shor.shenRegelMeasure, Shor.kerenMeasure, Measure.fraction]
  grind

/-! ## The two cases -/

/-- A tam goring in the victim's domain. The argument concludes full (1); it is learned
from keren in the public domain, half ("מה ברשות הרבים חצי נזק"); and the verse already
gives half everywhere. -/
def kerenBireshutHanizak : Argument :=
  { conclusion := 1, source := 1 / 2, baseline := 1 / 2 }

/-- Miriam as the sages read the verse (25a): the seven days of the Divine rebuke are written
(תסגר שבעת ימים), so seven is known without the argument. -/
def miriamChachamim : Argument :=
  { conclusion := 14, source := 7, baseline := 7 }

/-- Miriam as R. Tarfon reads it (25a): that verse is what teaches dayo (ההוא תסגר דדרשינן
דיו הוא), so nothing is known without the argument: שבעה דשכינה לא כתיבי. -/
def miriamTarfon : Argument :=
  { conclusion := 14, source := 7, baseline := 0 }

theorem keren_chachamim : kerenBireshutHanizak.chachamim = 1 / 2 := by
  simp [kerenBireshutHanizak, Argument.chachamim, Argument.withDayo]; grind

theorem keren_rabbiTarfon : kerenBireshutHanizak.rabbiTarfon = 1 := by
  simp [kerenBireshutHanizak, Argument.rabbiTarfon, Argument.DayoDefeats, Argument.withDayo]
  grind

/-- Each side, reading the verse its own way, gets Miriam's seven days. -/
theorem miriam_seven_days : miriamChachamim.chachamim = 7 ∧ miriamTarfon.rabbiTarfon = 7 := by
  simp [miriamChachamim, miriamTarfon, Argument.chachamim, Argument.rabbiTarfon,
    Argument.DayoDefeats, Argument.withDayo]
  grind

/-- For R. Tarfon, keren is a case where dayo would defeat the argument and Miriam is not:
his distinction (היכא דמפריך קל וחומר). -/
theorem defeats_keren_not_miriam :
    kerenBireshutHanizak.DayoDefeats ∧ ¬ miriamTarfon.DayoDefeats := by
  simp [kerenBireshutHanizak, miriamTarfon, Argument.DayoDefeats, Argument.withDayo]
  grind

/-- For the sages, Miriam is itself a case where dayo leaves the argument nothing to teach,
and dayo still applies: their answer to R. Tarfon's distinction. -/
theorem miriam_defeats_for_chachamim : miriamChachamim.DayoDefeats := by
  simp [miriamChachamim, Argument.DayoDefeats, Argument.withDayo]
  grind

/-- R. Tarfon cannot accept the sages' reading of the verse: with it, his rule would give
fourteen days against the written seven. Hence his reading of תסגר. -/
theorem tarfon_needs_his_reading : miriamChachamim.rabbiTarfon = 14 := by
  simp [miriamChachamim, Argument.rabbiTarfon, Argument.DayoDefeats, Argument.withDayo]
  grind

/-! ## The second argument: keren from regel

> אמר להם: אני לא אדון קרן מקרן, אני אדון קרן מרגל: ומה במקום שהקל על השן ועל הרגל ברשות
> הרבים — החמיר בקרן; מקום שהחמיר על השן ועל הרגל ברשות הניזק, אינו דין שנחמיר בקרן? אמרו לו:
> דיו לבא מן הדין להיות כנדון: מה ברשות הרבים חצי נזק, אף ברשות הניזק חצי נזק.

The first argument draws keren in the victim's domain from keren in the public domain (half).
The second draws it from eating and walking in the victim's domain (full). What dayo caps the
conclusion at depends on what "the case it is learned from" (הנדון) means:

* reading S: the case the argument is drawn from. In the second argument that is eating and
  walking in the victim's domain, full, so dayo caps at full and does nothing;
* reading K: keren's own known measure, in the public domain: half, in both arguments.

The sages' second answer caps at half ("מה ברשות הרבים חצי נזק"), so it holds under K and
fails under S. Under K the two arguments are the same argument, and R. Tarfon's switch gains
nothing; it does work only under S. The Gemara (24b–25a) does not take this up. -/

/-- The second argument, with dayo capping at `cap`. -/
def kerenMiregel (cap : Rat) : Argument :=
  { conclusion := 1, source := cap, baseline := 1 / 2 }

def readingS : Argument := kerenMiregel 1
def readingK : Argument := kerenMiregel (1 / 2)

/-- The sages' answer, half, comes out under K only. Under S their own rule gives full. -/
theorem sages_answer_needs_K : readingK.chachamim = 1 / 2 ∧ readingS.chachamim = 1 := by
  simp [readingK, readingS, kerenMiregel, Argument.chachamim, Argument.withDayo]
  grind

/-- Under K, the second argument is the first one. -/
theorem K_second_is_first : readingK = kerenBireshutHanizak := by
  simp [readingK, kerenMiregel, kerenBireshutHanizak]

/-- R. Tarfon, as the Gemara explains him, gets full damages either way, so on the Gemara's
account the second argument adds nothing to the first. -/
theorem tarfon_either_reading : readingS.rabbiTarfon = 1 ∧ readingK.rabbiTarfon = 1 := by
  simp [readingK, readingS, kerenMiregel, Argument.rabbiTarfon, Argument.DayoDefeats,
    Argument.withDayo]
  grind

/-- The two derivations reproduce the rulings in `BavaKama.Shor` for both opinions. -/
theorem matches_shor_table :
    (Shor.kerenMeasure .chachamim .tam .reshutHanizak).fraction =
        kerenBireshutHanizak.chachamim ∧
    (Shor.kerenMeasure .rabbiTarfon .tam .reshutHanizak).fraction =
        kerenBireshutHanizak.rabbiTarfon := by
  rw [keren_chachamim, keren_rabbiTarfon]
  simp [Shor.kerenMeasure, Measure.fraction]

end BavaKama.KalVachomer
