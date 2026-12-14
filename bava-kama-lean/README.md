# Bava Kama in Lean 4

Rules from Mishnah Bava Kama, with some of the Gemara's arguments about them, written
as Lean 4 definitions. The Mishnah's own claims are stated as theorems, and Lean's kernel
checks every proof. There are 123 theorems and no `sorry`. It uses core Lean only (no
Mathlib), so it builds in seconds.

**[REPORT.md](REPORT.md)** covers the whole tractate (79 mishnayot). It lists the 14
contradictions found under a literal reading, how the Gemara resolves each (or that the
pages read do not), and the checks of the Mishnah's arguments and arithmetic, all with
the Lean theorems that prove them.

## Build and run

```bash
lake build
```

```bash
lake exe bavakama
```

`lake build` checks every proof and prints the audit: the axioms each main theorem rests
on. Only Lean's standard axioms appear (`propext`, `Classical.choice`, `Quot.sound`), or
none. `lake exe bavakama` runs the rules on the Mishnah's own cases and prints the rulings.

## What is proved

| Module | Source | Main results |
|---|---|---|
| `Avot` | Mishnah 1:1; Gemara 3b, 6a | Learning a case from others (בנין אב, מה הצד) as a rule on features, proved equal to its dialectical form (every פירכא answered by a יוכיח). Then each claim of the Mishnah: the ox and the mav'eh cannot be learned from each other; fire cannot be learned from the two; the pit from none of the other three; what all four share is exactly "their way is to do damage and guarding them is yours". The Gemara's stone left on the roof is learned from the pit and fire together, but from neither alone. |
| `Shor` | Mishnah 1:4, 2:1–2:5, 3:9 | Tam and mu'ad, the five tam acts, the public and private domains. A tam pays at most half, and only out of its own body; a mu'ad pays in full. The three cases of the ox worth a maneh compute as the Mishnah says. Dividing as Exodus 21:35 describes gives the same result as the half-damage rule **exactly when** the two oxen are worth the same, which is why the Mishnah reads the verse that way. R. Meir and R. Yehuda on becoming mu'ad. Wild animals and R. Eliezer. |
| `KalVachomer` | Mishnah 2:5; Gemara 25a | R. Tarfon's a-fortiori argument and the sages' *dayo*. Half for the sages and full for R. Tarfon. The two views can disagree only where dayo would leave the argument nothing to teach (מפריך קל וחומר), as the Gemara says. Miriam's seven days under each side's reading of the verse; R. Tarfon's rule with the sages' reading would give fourteen. The second argument (keren from regel): the sages' reply holds only if dayo caps at keren's own measure. The derived values match the table in `Shor`. |
| `BorVeEsh` | Mishnah 5:5–5:7, 6:4–6:5; Gemara 54a | Ten handbreadths; vessels exempt (5:6) and people exempt (the Gemara's "an ox, not a person"); sending fire by a minor; hidden goods in a burning stack. |
| `Geneivah` | Mishnah 7:1–7:4 | Double payment, and four and five. The Mishnah's opening sentence, that the scope of double payment is wider than that of four and five, proved about the payment rule; no fine on one's own admission (מודה בקנס פטור); no fine for a thief who stole from a thief. |
| `Chovel` | Mishnah 2:6, 8:1, 8:4 | The five heads of payment; shame only with intent; "a person is always mu'ad"; who pays now, later, or never. |
| `Consistency` | | A ruling as a constraint on how cases are decided; a set of rulings is consistent when one decision satisfies them all. |
| `Contradictions` | the whole tractate; Gemara as cited | Fourteen clashes under a literal reading, each proved; and each set of rulings as the Gemara qualifies it, proved consistent. See REPORT.md. |
| `Arguments` | 3:8, 4:1, 5:4, 7:2–7:4, 9:6, 9:7, and others | Paying on the excess against setting off debts; R. Shimon's sums and R. Meir's order; the reductio in 5:4; "payment of three"; the chain of fifths ends; one principle for fifteen rulings on capital crimes. |

## What a proof here means

Lean proves that the theorems follow from the definitions. It cannot prove that the
definitions say what the Mishnah says. That part is a reading, and you can check it by
comparing each definition with the Hebrew quoted beside it.

Choices and limits of the model:

- Mishnah 1:1 follows Shmuel's reading (Gemara 3b): the *mav'eh* is damage by eating and
  the ox is damage by walking. The table of features holds only the distinctions the
  Mishnah and the Gemara at 3b and 6a draw. It proves the Mishnah's own claims, and is not
  a full account of which damager could be learned from which.
- R. Tarfon's view follows the Gemara's explanation (25a): he holds dayo except where it
  would defeat the argument.
- Some things are not modeled: liability "by the laws of Heaven", the further exemptions
  for accidents in personal injury, and whether pebbles can become mu'ad.
- Quotations of the Mishnah are checked against Kehati's text as given on Sefaria, and
  Gemara references against Sefaria's text of the pages cited. Textual variants were not
  checked.
