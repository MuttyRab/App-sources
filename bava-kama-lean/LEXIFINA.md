# Bava Kamma, audited the way Lexifina audited the US Code

In December 2026 Lexifina reported that turning the US Code and the CFR into Lean exposed tens
of thousands of faults ([general law](https://lexifina.com/blog/logical-errors-in-us-law),
[Title 26](https://lexifina.com/blog/formalizing-the-us-tax-code)). This file applies the same
method to Bava Kamma: the Mishnah, the whole Bavli (2a–119b) and every verse the Bavli cites.

## What Lexifina did, and the Bava Kamma counterpart

| Lexifina (US law) | Here (Bava Kamma) |
|---|---|
| Official XML of the Code → every section, subdivision and cross-reference becomes a Lean value | Sefaria texts → the Tanakh's structure (39 books, 929 chapters, 23,206 verses), all 428 printed verse citations and 80 prose quotations become Lean values (`BavaKama/Refs/`) |
| Each reference list carries a theorem: every reference names a provision that exists and is in force | Each perek's citation list carries a theorem: every citation names a verse that exists and holds the quoted words (`perek1_ok` … `perek10_ok`) |
| Each fault has a certificate: a short Lean statement that carries its evidence and proves the fault | Same (`Refs.decalogue_exodus`, `Refs.misquote_87a`, …) |
| A test suite that fails when a new release adds a fault | `Refs.faults` lists the failing citations; regenerating from a new text either keeps the list or breaks `lake build` (`scripts/run.sh`) |
| Mechanical checks ("So in original", tables of moved sections): scripts, not proofs, so every hit is read | The Vilna Mishnah aligned word by word with the Bavli's copy; integrity checks on the source data; the Talmud's own flags (קשיא, תיובתא, תיקו) |
| Rules typed from section text; clashes found by reading, confirmed by a second reading | Already done for all 79 mishnayot in [REPORT.md](REPORT.md): 14 literal contradictions proved, and how each is resolved |

Lexifina's limits apply here too. A proof is certain, but it only shows where the structure
breaks. Only reading can tell that two rules clash. And the "second reading" of every hit below
is mine; no independent reader has checked it.

## Headline

| Layer | Method | Checked | Faults |
|---|---|---|---|
| Verse citations exist | proved | 428 | **0** missing chapters or verses |
| Quoted words are in the cited verse | proved | 428 | **2** in the Talmud's own text; 3 more follow the editors' Decalogue numbering (a convention, see [SHAS.md](SHAS.md)) |
| Prose quotations ("דכתיב", "אמר קרא" …) | proved | 80 | 0 |
| Citation numerals well formed | proved | 856 numerals | **1** typo |
| Mishnah vs the Bavli's copy of it | mechanical, all hits read | 4,261 words | 169 differences → **5** that matter, none a contradiction |
| Source integrity | mechanical, read | 236 amudim, 4,314 segments | 1 segment break inside a parenthesis |
| Contradictions between rulings | proved + reading ([REPORT.md](REPORT.md)) | 79 mishnayot | 14 literal clashes: 10 resolved by the Gemara, 4 by the commentators |
| Invalid arguments | proved ([REPORT.md](REPORT.md)) | 10 arguments | 0 (six rest on an unstated premise) |

Lexifina's counts are large because the US Code is large: 2.6 million subdivisions and 1.2
million references. [SHAS.md](SHAS.md) runs the same audit over all of Shas. Bava Kamma has 4,314 segments and 508 checkable verse references, and it
has had a millennium and a half of proofreaders. The same method finds a handful of faults,
almost all textual. **It found no new logical error.**

## 1. Verse references (proved)

Every `(שמות כא, כח)`-style citation in the Wikisource Bavli (CC-BY-SA) was parsed. Two things
were checked: the chapter and verse exist in the Tanakh table, and the words printed after the
citation occur in that verse. Spelling is compared without ו/י and with final forms folded; the
first word may differ by one prefix letter or a final ה (`BavaKama/Refs/Check.lean`).

* **428 citations, 423 pass.** For 387, two or more consecutive words match; for 34, a single
  word is quoted and the Gemara's own words follow ("ושלח זה הרגל"); 2 are reshaped verses that
  match on one word (below). `all_parsed` proves the stored numbers are the printed letters.
* **No citation points to a verse that does not exist** (`none_missing`).

### Five citations that fail, each with a certificate: two faults and three conventions

| # | Where | Citation | Fault | Whose |
|---|---|---|---|---|
| R1 | 54b | (שמות כ, ט) "עבדך ואמתך ובהמתך" | Words are in Exodus 20:10, not 20:9 | convention, not a fault |
| R2 | 54b | (דברים ה, יג) "ושורך וחמורך וכל בהמתך" | In Deuteronomy 5:14, not 5:13 | convention, not a fault |
| R3 | 54b | (דברים ה, יג) "למען ינוח עבדך ואמתך כמוך" | In Deuteronomy 5:14, not 5:13 | convention, not a fault |
| R4 | 87a | (דברים ו, א) "ואלה המצות החקים והמשפטים" | The verse reads "וזאת המצוה החקים והמשפטים". No verse has the Gemara's wording, which blends Deut 6:1 with the opening of Deut 12:1 ("ואלה החקים והמשפטים") | **Talmud text** (the Vilna text reads the same) |
| R5 | 92b | (בן סירא יג, יד) "כל עוף למינו ישכון ובני אדם לדומה לו" | Quoted as "משולש בכתובים", one of the Writings, but the line is Ben Sira, which is outside the 39 books | **Talmud text** |

**Correction.** This file first counted R1–R3 as the editor's mistakes. The audit of all of
Shas ([SHAS.md](SHAS.md)) shows they are a convention: inside the Ten Commandments the
Bavli's printed citations consistently follow a division in which "אנכי" and "לא יהיה לך" are
one verse (so the Sabbath verses come one number early), in 49 citations across the Talmud.
Lean still proves that the words are not in the verse as this table numbers it, which is all a
certificate can say; the reading decides it is a convention. R4 and R5 are in the Gemara's own words, and the commentators
saw both. For R5, Tosafot (92b): "כל עוף למינו ישכון — אין זה מקרא בכל התורה, ושמא בספר בן
סירא הוא". For R4, the Netziv (Haamek Davar on Deut 6:3) and the Torah Temimah (on Deut 6:1)
quote the passage with the verse's own wording, "וזאת המצוה", correcting it silently, and the
Steinsaltz edition cites it as "ראה דברים ו, א".

### Also proved

* **101b, numeral typo**: "(ויקרא הכ, ו)". `הכ` adds up to 25 but is not how 25 is written
  (`כה`). Read as 25, the citation is correct (`numeral_101b`).
* **Two reshaped quotations** (the "intended" kind in Lexifina's triage):
  * 103b: Mishnah 9:7 as the Bavli prints it adds "או" before "בפקדון" (Lev 5:21). The Vilna
    Mishnah and the Kaufmann manuscript do not.
  * 119a: the Gemara adds "רשע" into Job 27:17 ("יכין רשע וצדיק ילבש").
* **Prose quotations**: 152 formulas ("דכתיב", "שנאמר", "ת"ל" …) are not followed by a printed
  citation. In 80 of them, two or more words match a verse, and `prose_ok` proves each one. The
  other 72 are left unchecked, not counted as faults. Those formula words are also ordinary
  Aramaic ("כתיב ביה", "ואומר"), and a one-word match proves nothing.
* **Consistency**: three phrases are cited to different verses in different places ("כי ינצו
  אנשים", "לא תקחו כפר", "ויאמר ה' אל"). Each phrase occurs in both verses, so none is a
  fault.

## 2. The Mishnah against the Bavli's copy (mechanical, every hit read)

`scripts/mishnah_cmp.py` aligns the Vilna Mishnah (public domain) with the Mishnah text inside
the Bavli: 4,029 of 4,261 words agree at the spelling level. All 169 differences are listed in
[audit/mishnah_diff.tsv](audit/mishnah_diff.tsv):

| Kind | Count |
|---|---|
| Abbreviation (ר"מ, רה"ר, ד', א"ל …) | 47 |
| Ending (משלמים/משלמין, ה/א) | 35 |
| Article or prefix | 10 |
| Same meaning: grammar, gender, a small word (משלם/משלמת, נהר/נחל …) | 54 |
| Order of cases (3:7), proved the same set of cases in `Text.order_3_7` | 4 |
| Censors' substitutions (עובד כוכבים / כנעני) | 3 |
| Extractor's own chapter markers, and one editorial bracket | 11 |
| **Notable** | **5** |

The five notable ones, each checked against the Vilna Bavli (William Davidson) and the
Kaufmann manuscript:

1. **4:5, a conflicting figure.** The slave "whether worth a maneh" (Vilna Mishnah) or "a hundred
   maneh" (both Bavli editions and Kaufmann). That is 100 zuz against 10,000. It cannot change
   the ruling, because the 30 sela are owed whatever the slave is worth
   (`Text.figure_4_5`).
2. **9:9, wording that is wrong if read literally.** The Bavli's copy has "משלם קרן וחומש
   **ואשם** לבניו". Read literally, the guilt-offering, a sacrifice, is paid to the heirs.
   The Vilna Mishnah and Kaufmann lack "ואשם", and Melekhet Shlomo on 9:9 says it must go:
   "קרן וחומש לבניו — כך צ״ל, ומלת ואשם צריך למחוק אותה".
3. **9:7, a threshold worded three ways.** Chomesh is paid on chomesh "until the principal is
   less than a perutah" (Vilna Mishnah), "…from a perutah" (Bavli), or "…a perutah" (Kaufmann).
   The Vilna wording is what [REPORT.md](REPORT.md) A7 models.
4. **9:7, a misquoted verse.** The extra "או" described in section 1 above.
5. **8:1, a missing prooftext.** The Vilna Mishnah and Kaufmann give the verse for "no
   liability for shame without intent" ("שנאמר ושלחה ידה והחזיקה במבושיו"). The Bavli's copy
   states the rule without it.

## 3. Source integrity (mechanical)

* All 236 amudim are present, with no empty segments.
* Every Bavli chapter ends with a "הדרן" line. The ten chapters hold 56, 28, 13, 40, 30, 37, 63,
  88, 49 and 24 citations.
* One parenthesis opens in 44a:6 and closes in 44a:7. It is balanced across the break, so the
  fault is in Sefaria's segmentation, not the text. This is the counterpart of Lexifina's 30
  unclosed parentheses.
* Six segments repeat word for word. All are the Gemara repeating itself (e.g. "אלא דלא
  אפקרינהו לשמואל…" three times), not copying errors.

## 4. The Talmud's own ledger

The Gemara is itself a contradiction checker, and it marks its results. These are rough regex
counts, not proofs:

| Mark | Count |
|---|---|
| A contradiction between sources raised (ורמינהו, רמי) | 29 |
| A difficulty (קשיא), including 42 "לא קשיא" answers | 91 |
| A refutation (תיובתא) | 14 |
| A question left open (תיקו) | 15 |

So the text records its own open items: 15 undecided questions and about 14 refuted
statements. That is the closest thing in Bava Kamma to Lexifina's "official notes". These are
the tradition's own findings, not new ones.

## Reproduce

```
scripts/fetch.sh     # downloads the sources into data/ (not committed)
scripts/run.sh       # regenerates BavaKama/Refs/{Tanakh,Verses,Cites}.lean and audit/, then lake build
```

`run.sh` reproduces the committed Lean files byte for byte from the current Sefaria data. The
Python is the lossy step: it decides where a quotation starts and ends. Lean checks everything
after that, with `decide +kernel` and no axioms beyond Lean's own (`BavaKama/Audit.lean`).

Sources: Bavli, Wikisource Talmud Bavli (CC-BY-SA, via Sefaria); Tanakh, "Tanach with Text Only"
(public domain); Mishnah, ed. Romm, Vilna 1913 (public domain); Kaufmann manuscript, ed. Dan
Be'eri (public domain); William Davidson Talmud (CC-BY-NC), consulted for comparison only and
not redistributed.
