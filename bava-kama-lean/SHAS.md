# All of Shas, audited the way Lexifina audited US law

[LEXIFINA.md](LEXIFINA.md) applied Lexifina's method ([general law](https://lexifina.com/blog/logical-errors-in-us-law),
[Title 26](https://lexifina.com/blog/formalizing-the-us-tax-code)) to Bava Kamma. This file
applies it to the whole Mishnah (63 tractates), the whole Bavli (37), the whole Yerushalmi (39)
and three commentaries: Rashi and Tosafot on the Bavli, Bartenura on the Mishnah.

## What was put into Lean

| Layer | Lexifina (US law) | Here |
|---|---|---|
| Structure | Every section and subdivision of the Code | Every tractate of the Bavli with its page range (37, 5,350 amudim); every tractate of the Mishnah with its chapters and mishnayot (63, 524 chapters, 4,187 mishnayot); the Tanakh (39 books, 929 chapters, 23,212 verses) — `BavaKama/Shas/Tables.lean`, `BavaKama/Refs/Tanakh.lean` |
| References | 1.2 million cross-references, each proved to name a provision that exists and is in force | 57,959 references, each proved to name a verse, page or mishnah that exists; for a verse, that the quoted words are in it; for "earlier"/"later" (לעיל/לקמן), that it points that way — 34 files in `BavaKama/Shas/` |
| Certificates and regression | A Lean statement per fault; a suite that fails when a release adds one | Each file proves the status of every reference it holds (`statusesN`) and lists its faults (`faults_eq`); regenerating from a new text that adds a fault breaks the build |
| Mechanical checks, read | "So in original" notes, tables of moved sections | The Mishnah three ways (Vilna, the Bavli's copy, the Yerushalmi's copy); source integrity; each Talmud's own record of problems |
| Semantic | Rules typed from text; clashes found by reading, confirmed by a second reading | Bava Kamma only ([REPORT.md](REPORT.md)): 14 literal clashes, all resolved by the Gemara or the commentators. Not done for the rest of Shas |

Every proof is `decide +kernel`: Lean's kernel evaluates the check, no axioms beyond Lean's own
(`BavaKama/Audit.lean`). The Python extraction is not proved: it decides where a quotation
starts and ends, which tractate a bare "(דף כ.)" means from the words before it (a tractate or
chapter name), and which of the commentators' bare "(שם)" means a verse. Those choices are the
"lossy step", as Lexifina called its translation.

## References: 61,661 found

| Source | Verse citations | Chapter citations | Page references | Mishnah references | Prose quotations |
|---|---|---|---|---|---|
| Mishnah (Vilna) | 441 | 7 | | | 126 |
| Bavli (Wikisource) | 14,693 | 37 | | | 4,446 |
| Yerushalmi (Guggenheimer) | | | | | 3,475 |
| Rashi | 2,918 | 1,636 | 7,653 | 173 | |
| Tosafot | 1,089 | 626 | 21,984 | 431 | |
| Bartenura | 2 | 1,847 | 56 | 21 | |

Prose quotations are verses the text quotes after "דכתיב", "שנאמר", "אמר קרא" and the like,
with no printed citation; 5,249 were tied to a verse (two or more words in a row) and proved,
the rest are left unchecked (the formula words are also ordinary Aramaic). A bare "(שם)"
names no verse: 614 of those that did not match were left unchecked rather than counted.

### What Lean proves

| | Pass | Fault |
|---|---|---|
| Verse citations and quotations (27,646) | 27,379 (26,110 two words or more, 1,269 one word) | 49 Decalogue numbering, 208 no two words of the quote in the cited verse, 10 no such chapter |
| Page references (29,693) | 29,675 | 8 no such page, 6 impossible numeral, 4 "earlier"/"later" the wrong way |
| Mishnah references (620) | 610 | 7 no such chapter, 3 no such mishnah |

### After reading

| Class | Count | What it is |
|---|---|---|
| **Real** | **35** | Listed below |
| Real, estimated | ≈ 50 | Of 226 commentary citations not read one by one, a random sample of 30 had 7 real misdirected citations (Rashi on Menachot 63b cites Exodus 17 for 16:36; Tosafot on Sanhedrin 19a cites I Samuel 25:35 for 25:13; Rashi on Pesachim 92a cites Deut 23:12 for 23:11 …); the rest cite a passage without quoting it, or quote it after a translation |
| Convention | 66 | The editors' numbering of the Decalogue (below) |
| Intended | 75 | The Gemara names a prohibition ("בל תשחית", "בל תלין") rather than quoting it; one-word exegetical links ("חוקה … חוקה"); the list of prophetic readings at Megillah 31a; the deliberate changes for Ptolemy's translation (Megillah 9a); a quote that crosses a verse boundary ("במספר ארבעים", Makkot 3:10); a verse's own defective spelling ("מרשית") |
| Unresolved | 10 | A page reference whose tractate is named earlier in a long comment; needs reading in context |

**The 35:**

- **Misdirected verse citations in the editions' brackets (11).**
  - Vilna Mishnah:
    - Sanhedrin 2:4 (Deut 17:16 for 17:19), 2:5 (17:16 for 17:15), 6:1 (Lev 24:4 for 24:14), 10:6 (Deut 13:16 for 13:17);
    - Avodah Zarah 3:5 (Deut 7:12 for 12:2);
    - Sotah 1:8 (II Sam 16 for 15:6).
  - Wikisource Bavli:
    - Sanhedrin 32b (Deut 16:21 for 16:20), 56b (Hos 5:12 for 5:11);
    - Keritot 26a (Num 35:34 for 35:33);
    - Bekhorot 6a (Lev 18 for 11:4);
    - Niddah 63a (Micah 3 for 2:13).
- **Misprinted chapter numbers (8):**
  - Rashi: "(ויקרא ינ)" twice, "(שמות נב)", "(במדבר כת)", "(דה"א לז)";
  - Tosafot: "(רות נ)", "(שמות ינו)";
  - Bartenura: "(במדבר לז)", Numbers having 36 chapters.
- **Page references (12):**
  - past a tractate's end, all three Tosafot: Chagigah 27b (Rashi, Shabbat 32b), Meilah 58a (Shabbat 89b), Yevamot 150b for 103b (Rosh Hashanah 28a);
  - impossible numerals, all three Tosafot: "פמ", "צפ", "פנ";
  - no page number: two in Tosafot;
  - "earlier" pointing later, or "later" pointing earlier: Rashi on Kiddushin 64a; Tosafot on Shabbat 54a (23b for 63b); Tosafot on Zevachim 61b, twice.
- **Mishnah references (3):** Tosafot cites Kilayim chapter 40, a chapter 200, and a mishnah 50.
- **In the Talmud's own text (1):** Bava Kamma 92b quotes Ben Sira as one of "the Writings". The other Talmud-text fault found in Bava Kamma, the misquotation at 87a, is a misquote rather than a misdirected reference.

**The Decalogue.** Inside the Ten Commandments the Bavli's printed citations follow a division
in which "אנכי" and "לא יהיה לך" are one verse and the four short commandments are one. 49
citations that point a verse or so early (Shabbat 153b, Beitzah 15b, Shevuot 31a, and Bava
Kamma 54b, which LEXIFINA.md first counted as faults) are that convention. Seventeen more in
the rest of Exodus 20 and Deuteronomy 5 are offset the same way. None is counted as a fault.

## The Mishnah three ways

| Copy | Words | Same at the spelling level |
|---|---|---|
| The Bavli's copy, 37 tractates | 117,274 | 108,184 (92%) |
| The Yerushalmi's copy, 38 tractates | 108,914 | 98,009 (90%) |

**Conflicting figures**, Lexifina's largest semantic class. A number was flagged wherever the
two copies differ in a number word or an abbreviated numeral: 470 places. After reading the
numbers as values ("שמונה עשרה" = "י"ח" = 18), 14 differ in value, and on reading, three are
real (the rest are word order or misalignment):

- **Ketubot 7:4.** A husband who vows to keep his wife from her father's house while he lives in
  another city may keep her through one festival; the Vilna Mishnah has him divorce her at the
  *third*, the Yerushalmi's copy at the *second*.
- **Maasrot 2:6.** An issar for "ten figs I'll pick" (Vilna) or "twenty figs" (Yerushalmi).
- **Bava Kamma 4:5.** The slave "worth a maneh" or "a hundred maneh", as LEXIFINA.md found.
  The ruling does not depend on it.

Another 280 places have a number in one copy only. A sample of 25 was mostly notation and
noise (the Name abbreviated, "מעשר" read as "ten", ד/ר swaps), with one real legal variant:
**Yevamot 16:3**, where testimony that a man died is accepted only "within three days" in the
Vilna Mishnah and "until his soul departs" in the Yerushalmi's copy.

## Integrity

- **Brackets.** 225 segments open a bracket they do not close: Bavli 89, Rashi 41, Tosafot 71,
  Yerushalmi 23, Bartenura 1. The one read (Bava Kamma 44a) is a segment break inside an
  editor's parenthesis. This is the counterpart of Lexifina's 30 unclosed parentheses.
- **Missing text.** Nazir 33b has no text in the source. Sefaria has no Rashi or Tosafot on
  Tamid.
- **Count claims.** "These are the N things" was searched for; the Vilna punctuation does not
  mark list items reliably, and the two claims found (Yevamot 1:1, Avot 5:6) are right once read.

## Each Talmud's own record

The Talmud marks its own problems. These are rough counts of the marks, not proofs:

| | Bavli | Yerushalmi |
|---|---|---|
| A contradiction between sources raised (ורמינהו, רמי) | 744 | |
| A difficulty (קשיא) | 1,895, of which 1,016 "no difficulty" answers | 77 |
| A refutation (תיובתא) | 330 | |
| A question left open (תיקו; Yerushalmi תיבעי, צריכה) | 204 | ≈ 290 |
| The text declared corrupt or short (שבשתא, חסורי מיחסרא) | 69 | |
| A resolution (Yerushalmi תיפתר) | | 424 |

These are the tradition's own findings: questions it knows it left open, statements it
refuted, and places it says its own text is short.

## Compared with Lexifina

| | US law (Lexifina) | Shas (here) |
|---|---|---|
| Size | ≈ 2.6 million subdivisions, ≈ 2.2 million rules | ≈ 260,000 segments and comments, ≈ 47 million characters |
| References checked | 1,214,903 | 61,661 found, 57,959 proved |
| Broken references | 5,934 (0.49%) | 35 confirmed + ≈ 50 estimated ≈ 85 (≈ 0.14%) |
| Faults proved in Lean | 26,186 | 295 references fail a proved check; after reading, 35 are errors |
| Conflicting figures | 992 | 3 between copies of the Mishnah |
| Logic errors (clashes, circular definitions, vacuous conditions) | 2,290 | Bava Kamma only: 14 literal clashes, every one answered by the Gemara or the commentators; the rest of Shas was not read |
| Unclosed parentheses | 30 (Title 26) | 225 bracket splits, mostly segmentation |
| Who finds the errors | Lexifina's audit | Mostly the text's own tradition: Tosafot flags Ben Sira, Melekhet Shlomo deletes "ואשם", the Bavli marks 204 open questions and 69 corrupt passages |

The difference in rates has three plain causes:

- **Size.** Shas is about a tenth of the US Code by references checked.
- **Age.** The text has been fixed for many centuries and copied, printed and corrected for
  most of that time, while the US Code changes every year and its references go stale (67 of
  Lexifina's 138 real Title 26 faults were stale references).
- **Where the faults live.** Almost every fault here is in the *editorial apparatus* (printed
  brackets and page numbers added by editors and printers), not in the text's own words. The
  text's own words yielded two reference faults (Bava Kamma 87a and 92b, both known), three
  conflicting figures between copies, and no logical error that the tradition had not already
  answered.

## Reproduce

```
scripts/fetch.sh          # the Tanakh (and Bava Kamma)
scripts/shas/run.sh       # everything else: fetch, extract, triage, generate Lean, compare, build
```

Each Lean module is built on its own: a kernel check of a few hundred references needs
about 3 GB. The generated files are reproduced byte for byte from the same Sefaria data.

Sources: Bavli, Wikisource Talmud Bavli (CC-BY-SA); Mishnah, ed. Romm, Vilna 1913 (public
domain); Yerushalmi, Guggenheimer edition (CC-BY); Rashi and Tosafot, Vilna edition (public
domain); Bartenura, Torat Emet (CC-BY-NC, read only, not redistributed beyond short quotations);
Tanakh, "Tanach with Text Only" (public domain).
