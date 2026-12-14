import BavaKama.Refs.Cites
import BavaKama.Refs.Verses

/-!
# The verse-reference audit

This is the Bava Kamma counterpart of Lexifina's reference layer for the US Code. There, every
cross-reference list carries a theorem that each reference names a provision that exists, and
each fault carries a certificate: a short Lean statement that holds the evidence and proves the
fault. Here the references are the 428 verse citations printed in the Wikisource Bavli, and the
80 prose quotations the generator could tie to one verse.

Every theorem is closed by `decide` (with `+kernel`, so Lean's kernel evaluates it directly):
no axioms beyond Lean's own, and no compiled code is trusted.

What the proofs cannot show is whether the Python extraction read the page correctly. The data
carries the evidence instead: the printed numerals (checked against the stored chapter and
verse by `all_parsed`) and the printed words. The spelling rules are in `BavaKama.Refs.Check`.
-/

namespace BavaKama.Refs

/-! ## Structure -/

theorem book_count : Book.all.length = 39 := by decide

theorem chapter_count : (Book.all.map (·.chapters.length)).sum = 929 := by decide +kernel

theorem verse_count : (Book.all.map (·.chapters.sum)).sum = 23212 := by decide +kernel

theorem cite_count : cites.length = 428 := by decide +kernel

theorem cites_by_perek :
    [perek1, perek2, perek3, perek4, perek5, perek6, perek7, perek8, perek9, perek10].map List.length
      = [56, 28, 13, 40, 30, 37, 63, 88, 49, 24] := by decide +kernel

theorem prose_count : prose.length = 80 := by decide +kernel

/-- The chapter and verse stored for each citation are the values of its printed letters. -/
theorem all_parsed : cites.all Cite.parsed = true := by decide +kernel

/-! ## The reference lists

As Lexifina's reference lists each carry a theorem, each chapter's citations carry one: every
citation in it names a verse that exists and holds the quoted words, except the named faults. -/

theorem perek1_ok : perek1.all (·.status verses == .ok) = true := by decide +kernel
theorem perek2_ok : perek2.all (·.status verses == .ok) = true := by decide +kernel
theorem perek3_ok : perek3.all (·.status verses == .ok) = true := by decide +kernel
theorem perek4_ok : perek4.all (·.status verses == .ok) = true := by decide +kernel
theorem perek5_ok :
    (perek5.filter (·.status verses != .ok)).map (·.id) = ["54b:13.1", "54b:13.2", "54b:28.1"] := by
  decide +kernel
theorem perek6_ok : perek6.all (·.status verses == .ok) = true := by decide +kernel
theorem perek7_ok : perek7.all (·.status verses == .ok) = true := by decide +kernel
theorem perek8_ok :
    (perek8.filter (·.status verses != .ok)).map (·.id) = ["87a:2.1", "92b:13.3"] := by
  decide +kernel
theorem perek9_ok : perek9.all (·.status verses == .ok) = true := by decide +kernel
theorem perek10_ok : perek10.all (·.status verses == .ok) = true := by decide +kernel

/-- Every prose quotation is in the verse the generator named, two or more words in a row. -/
theorem prose_ok : prose.all (·.ok verses) = true := by decide +kernel

/-- **Regression.** The citations that fail, and how. Regenerating the data from a new release of
the text either keeps this list or breaks the build, as Lexifina's suite fails when a new
release of the US Code adds a fault. -/
theorem faults :
    (cites.filter (·.status verses != .ok)).map (fun c => (c.id, c.status verses)) =
      [("54b:13.1", .notInVerse), ("54b:13.2", .notInVerse), ("54b:28.1", .notInVerse),
       ("87a:2.1", .notInVerse), ("92b:13.3", .outsideTanakh)] := by
  decide +kernel

/-- No citation names a chapter or verse that does not exist. -/
theorem none_missing : (cites.filter (·.status verses == .noSuchVerse)).length = 0 := by
  decide +kernel

/-- Numerals: one citation spells its chapter in a non-standard way. -/
theorem numerals : (cites.filter (!·.wellFormed)).map (·.id) = ["101b:6.1"] := by decide +kernel

/-! ## Fault certificates

Each states the citation as printed, the words after it, and the evidence that proves the fault. -/

def byId (id : String) : Cite := (cites.find? (·.id == id)).getD default

def inVerse (r : VRef) (q : List String) : Bool :=
  match lookup verses r with
  | some v => v.has q
  | none => false

/-- **R1. 54b, Exodus.** The baraita contrasts the two Decalogues: "בדברות הראשונות נאמר עבדך
ואמתך ובהמתך". The edition cites Exodus 20:9. Not even the first quoted word starts a match
in 20:9; all three words stand in 20:10. -/
theorem decalogue_exodus :
    (byId "54b:13.1").ref = some ⟨.exodus, 20, 9⟩ ∧
    (byId "54b:13.1").quote.take 3 = ["עבדך", "ואמתך", "ובהמתך"] ∧
    inVerse ⟨.exodus, 20, 9⟩ ((byId "54b:13.1").quote.take 1) = false ∧
    inVerse ⟨.exodus, 20, 10⟩ ((byId "54b:13.1").quote.take 3) = true := by
  decide +kernel

/-- **R2. 54b, Deuteronomy.** "ובדברות האחרונות נאמר ושורך וחמורך וכל בהמתך", cited to
Deuteronomy 5:13. The words are in 5:14. -/
theorem decalogue_deuteronomy :
    (byId "54b:13.2").ref = some ⟨.deuteronomy, 5, 13⟩ ∧
    (byId "54b:13.2").quote.take 4 = ["ושורך", "וחמורך", "וכל", "בהמתך"] ∧
    inVerse ⟨.deuteronomy, 5, 13⟩ ((byId "54b:13.2").quote.take 1) = false ∧
    inVerse ⟨.deuteronomy, 5, 14⟩ ((byId "54b:13.2").quote.take 4) = true := by
  decide +kernel

/-- **R3. 54b, Deuteronomy again.** "למען ינוח עבדך ואמתך כמוך", cited to Deuteronomy 5:13;
the words are in 5:14. The three Decalogue citations are all one verse early. Across all of
Shas the Bavli's printed citations inside the Ten Commandments follow a division in which
"אנכי" and "לא יהיה לך" are one verse (`BavaKama.Shas`, SHAS.md), so R1–R3 are that
convention, not errors: the words are not in the verse as this table numbers it, and that is
all the certificate claims. -/
theorem decalogue_deuteronomy' :
    (byId "54b:28.1").ref = some ⟨.deuteronomy, 5, 13⟩ ∧
    (byId "54b:28.1").quote.take 5 = ["למען", "ינוח", "עבדך", "ואמתך", "כמוך"] ∧
    inVerse ⟨.deuteronomy, 5, 13⟩ ((byId "54b:28.1").quote.take 1) = false ∧
    inVerse ⟨.deuteronomy, 5, 14⟩ ((byId "54b:28.1").quote.take 5) = true := by
  decide +kernel

/-- **R4. 87a, a misquotation in the Gemara's own text.** Rav Sheisha explains why Rabbi Yehuda
exempts a blind man from the commandments: "אמר קרא ואלה המצות החקים והמשפטים". The cited
verse, Deuteronomy 6:1, opens "וזאת המצוה החקים והמשפטים". The quote's last two words are in
the verse, its first two are not; "ואלה ... החקים והמשפטים" is the opening of Deuteronomy 12:1.
The William Davidson (Vilna) text reads the same, so this is the Talmud's wording, not the
web edition's. (That no verse holds all four words is a search of the whole Tanakh by the
generator, not part of this proof.) -/
theorem misquote_87a :
    (byId "87a:2.1").ref = some ⟨.deuteronomy, 6, 1⟩ ∧
    (byId "87a:2.1").quote.take 4 = ["ואלה", "המצות", "החקים", "והמשפטים"] ∧
    inVerse ⟨.deuteronomy, 6, 1⟩ ((byId "87a:2.1").quote.take 1) = false ∧
    inVerse ⟨.deuteronomy, 6, 1⟩ (((byId "87a:2.1").quote.drop 2).take 2) = true ∧
    inVerse ⟨.deuteronomy, 6, 1⟩ ["וזאת", "המצוה", "החקים", "והמשפטים"] = true ∧
    inVerse ⟨.deuteronomy, 12, 1⟩ ["ואלה", "החקים", "והמשפטים"] = true := by
  decide +kernel

/-- **R5. 92b, a verse from outside the Tanakh.** Rava asks for the source of the saying "every
bird dwells with its kind"; Rabbah bar Mari answers that it is "written in the Torah, repeated
in the Prophets and tripled in the Writings (ומשולש בכתובים)", and for the Writings quotes "כל
עוף למינו ישכון ובני אדם לדומה לו". The edition cites it to Ben Sira, which is not one of the
39 books. The Gemara calls a Ben Sira line one of "the Writings". -/
theorem outside_92b :
    (byId "92b:13.3").bookName = "בן סירא" ∧ (byId "92b:13.3").ref = none ∧
    (byId "92b:13.3").status verses = .outsideTanakh ∧
    (Book.all.map Book.hebrew).contains "בן סירא" = false := by
  decide +kernel

/-- **R6. 101b, a misspelled numeral.** "(ויקרא הכ, ו) לאכלה": the chapter is printed `הכ`,
which adds up to 25 but is not how 25 is written (`כה`). Read as 25, the citation is right:
"לאכלה" is in Leviticus 25:6. -/
theorem numeral_101b :
    (byId "101b:6.1").chH = "הכ" ∧ hebValue "הכ" = 25 ∧ numeralOk "הכ" = false ∧
    canonical 25 = "כה".toList ∧ (byId "101b:6.1").ref = some ⟨.leviticus, 25, 6⟩ ∧
    (byId "101b:6.1").status verses = .ok := by
  decide +kernel

/-! ## Variants that pass on one word

Two citations pass only on their first word, though several words are quoted: the text has
reshaped the verse. -/

/-- 103b: Mishnah 9:7 as the Bavli prints it: "שנאמר או בפקדון או בתשומת יד או בגזל", for
Leviticus 5:21's "בפקדון או בתשומת יד או בגזל". The Bavli's copy (both editions checked) adds a
leading "או"; the Vilna Mishnah and the Kaufmann manuscript quote the verse without it. -/
theorem variant_103b :
    (byId "103b:2.1").quote.take 3 = ["או", "בפקדון", "או"] ∧
    inVerse ⟨.leviticus, 5, 21⟩ ((byId "103b:2.1").quote.take 2) = false ∧
    inVerse ⟨.leviticus, 5, 21⟩ (((byId "103b:2.1").quote.drop 1).take 5) = true := by
  decide +kernel

/-- 119a: "וכתיב יכין רשע וצדיק ילבש", for Job 27:17's "יכין וצדיק ילבש". The Gemara adds
"רשע", the subject the verse leaves implicit (the Vilna text reads the same): the "intended"
kind in Lexifina's triage. -/
theorem variant_119a :
    (byId "119a:7.1").quote = ["יכין", "רשע", "וצדיק", "ילבש"] ∧
    inVerse ⟨.job, 27, 17⟩ ((byId "119a:7.1").quote.take 2) = false ∧
    inVerse ⟨.job, 27, 17⟩ ["יכין", "וצדיק", "ילבש"] = true := by
  decide +kernel

end BavaKama.Refs
