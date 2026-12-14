# Mishnah Bava Kamma: contradictions and logical errors, checked in Lean

This report covers all 79 mishnayot of Bava Kamma. It lists every contradiction and every
logical problem found by the method below, and gives the Lean theorem that proves each one.

## Method

1. **Text.** The Mishnah text is Kehati's, fetched from Sefaria, with the William Davidson English
   alongside. Every ruling in the Lean files quotes the Hebrew it encodes.
2. **Literal reading.** General statements ("זה הכלל", "אדם מועד לעולם", "מה בין תם למועד")
   are read as universal claims. Rulings are written as constraints on a *decision*, a
   function that gives each case its outcome.
3. **Contradiction.** A set of rulings is contradictory when no decision satisfies all of
   them. Lean proves this (`literal_contradiction`, `clash…`).
4. **Resolution.** The rulings are then restated as the Gemara qualifies them. Lean proves
   them consistent by exhibiting a decision that satisfies them all (`…_consistent`). A
   resolution is credited to the Gemara only if it was read on the page cited. Where the
   pages read do not address a clash, the commentators on the Mishnah were checked (Rambam,
   Bartenura, Tosafot Yom Tov, Melekhet Shlomo, Tiferet Yisrael), and the source is named.
5. **Arguments.** Where the Mishnah argues, counts or computes, the step is checked: an
   a-fortiori argument, a reductio, a sum, a recursion.

### What a proof here does and does not show

Lean proves that the rulings, *as encoded*, contradict each other or are consistent. It
cannot prove that the encoding reads the Mishnah correctly; that depends on the reading,
and the quoted Hebrew beside each definition is there to check it. Every literal
contradiction below depends on reading a general statement as universal. Most of the
resolutions consist in denying exactly that.

"All" means all that this method finds in the 79 mishnayot. A reader who brings in more
background law, or reads a statement differently, could find clashes not listed here. The
Gemara was consulted only to check how it handles each clash. The pages read are listed at
the end. The rest of the Gemara, and the commentators (apart from Rashi on 33a), were not
checked.

### Verify

```bash
lake build
```

```bash
lake env lean BavaKama/Contradictions.lean
```

The first command checks every proof and prints the axioms each main theorem uses. Only
Lean's standard axioms appear (`propext`, `Classical.choice`, `Quot.sound`), or none. There is
no `sorry`. The second command re-checks one file from source, bypassing Lake's cache.

## Summary

- **14 contradictions under the literal reading** (C1–C14), each proved in Lean.
  - **Resolved by the Gemara on the pages read (10):** C1, C2, C3, C4, C5, C7, C8, C9,
    C13, C14. C7's exemptions get their reasons partly from the Gemara and partly from the
    Mishnah itself.
  - **Resolved by the commentators (4):** C6, C10, C12, and the 9:2 cases of C11 (its land
    case is resolved at 117b). The Gemara pages read do not address them; the commentators
    do, three of them the way this project first proposed. For C6 they go further: the
    words "ובכל מקום" are probably not original (Melekhet Shlomo; absent in Kaufmann).
  - Every resolved set is proved consistent.
- **No argument in the Mishnah is invalid given its premises.** R. Tarfon's a-fortiori
  arguments, the Sages' dayo, Rabban Shimon ben Gamliel's reductio, the counts, the sums in
  4:1 and the chain of fifths in 9:7 all check.
- **Six places where a step needs something the text does not say, or holds only in part:**
  1. **3:8:** the rule of "paying on the excess" (as Rashi explains it) does not follow from
     applying 1:4's rates to each injury and setting off the debts. With one tam and one
     mu'ad the two methods differ, and the one who pays can change (A3).
  2. **2:5:** the Sages' answer to R. Tarfon's second argument follows from their own maxim
     only under one reading of dayo (A2).
  3. **7:3:** "payment of three" is right for an ox; for a sheep it is two (A6).
  4. **1:4:** "five mu'ad" is followed by eleven names (C3).
  5. **4:3:** the word רעהו cannot yield the gentile rulings in either reading (C13, the
     Gemara's own objection).
  6. **4:1:** R. Meir's order of payment needs a premise the Mishnah does not state. Rava
     supplies it (A4).

## Contradictions

| # | Mishnayot | The literal clash | Lean | Resolution | Source |
|---|---|---|---|---|---|
| C1 | 3:11 / 5:1 | 3:11: the claimant must prove (המוציא מחברו עליו הראיה). 5:1: a doubt about the calf is split (a quarter). | `Safek.literal_contradiction` | 5:1 is Sumchus (ממון המוטל בספק חולקין); the Sages call the burden of proof "a great rule". | Gemara 46a (Rav Yehuda in Shmuel's name) |
| C2 | 1:4 / 2:5 | 1:4 counts the ox that damages in the victim's domain as mu'ad (full). 2:5: the Sages say half. | `ShorHamazik.literal_contradiction` | This clause of 1:4 is R. Tarfon's (רישא רבנן וסיפא רבי טרפון). Other answers are given too. | Gemara 15b (Shmuel); 16a (Ravina) |
| C3 | 1:4 | "חמשה מועדין", then eleven are named. | `Counts.chamishah_muadin_names_eleven` | The text is abbreviated (חסורי מחסרא). | Gemara 16a (Ravina) |
| C4 | 1:4 / 4:5, 4:3 | "The only difference between tam and mu'ad" is half against full. But 4:5 says a tam is exempt from kofer, and 4:3 says a gentile's tam pays in full. | `MahBein.clash_with_kofer`, `MahBein.clash_with_gentile` | 1:4 is R. Yosei HaGelili (a tam pays half kofer); 4:5 is the Sages. For gentiles there is a separate verse. | Gemara 15a; 38a |
| C5 | 1:1, 1:2 / 1:4 | Every payment is "from the best of his land". A tam pays "from its body". | `Meitav.literal_contradiction` | 1:1 speaks of what is mu'ad from the outset. | Gemara 4a |
| C6 | 1:2 / 2:2 | Liability "in every place" except the damager's own and the shared domain, so the public domain is included. 2:2: eating in the public domain is exempt. | `BechalMakom.literal_contradiction` | The words "ובכל מקום" are probably not original: R. Yehosef deleted them and found them missing "in all the books"; the Kaufmann manuscript lacks them. Keeping them, 1:2's place clause is qualified by chapter 2 for eating and walking. | Melekhet Shlomo on 1:2; Bartenura and Tosafot Yom Tov on 1:2 (citing Rashi 13b). Not found on 9b–10a or 13b–14a |
| C7 | 2:6 / 3:1, 3:5, 3:6, 8:5, 8:7 | "A person is always mu'ad… pays in full". Six rulings exempt a person. | `AdamMuad.clash` (any exemption) | 2:6 means a person never pays half. Each exemption has its own reason: people don't watch the road (27b); both had the right to walk (3:5); running at Friday dusk is permitted (32a); a capital crime (8:5); a waiver (8:7). | Gemara 27b, 32a; Mishnah 3:5, 8:5, 8:7 |
| C8 | 5:3 / 4:5 | An ox that falls into a pit onto a father or son "pays kofer". A tam is exempt from kofer. | `KoferBabor.literal_contradiction` | Rav: an ox mu'ad to fall on people in pits. Shmuel: R. Yosei HaGelili. Ulla: R. Yosei HaGelili together with R. Tarfon. | Gemara 48b ("ואמאי? הא תם הוא!") |
| C9 | 4:4 | The ox of a deaf-mute, imbecile or minor is exempt, yet the court appoints a guardian for it. | `Apotropos.literal_contradiction` | Rava: the guardian is appointed once the ox is shown to gore habitually, to make it mu'ad. | Gemara 39a ("הא גופא קשיא") |
| C10 | 8:2 / 4:5 | "An ox pays only for the damage". 4:5: kofer, and thirty sela'im for a slave. | `RakNezek.literal_contradiction` | 8:2 compares injuries, not deaths: "only the damage" comes from "איש בעמיתו — ולא שור בעמיתו". | Bartenura on 8:2. Not found on 87a |
| C11 | 9:1 / 9:2, 10:5 | "All robbers pay as at the time of the robbery". Yet in five cases the robber says "here is yours before you". | `KeshaatHagezelah.clash_9_2`, `clash_10_5` | Land is not subject to robbery's payments (כלל ופרט וכלל). In 9:2, the robber pays where the object itself changed, and returns it where it is whole and lost value only through its legal status. | Land: Gemara 117b. The 9:2 cases: Bartenura and Tosafot Yom Tov on 9:1–9:2 (שינוי קונה, from "אשר גזל"; Gemara 66a–67a) |
| C12 | 3:10 / 8:5 | Blinding his own slave: "liable". Wounding his own slave: "exempt from all". | `EvedKenaani.literal_contradiction` | The two words name different obligations: freeing the slave (Exodus 21:26–27), and the five payments. | Rambam on 3:10 ("the slave goes free, as the verse explains"); Bartenura, Tiferet Yisrael |
| C13 | 4:3 | The consecrated-ox rulings rest on רעהו and are symmetric; the gentile rulings are not. No reading of רעהו yields both gentile rulings. | `Reiehu.mimah_nafshach` | A different verse (ראה ויתר גוים). | Gemara 38a (the Gemara's own ממה נפשך) |
| C14 | 4:9 | R. Yehuda: a guarded tam pays, a guarded mu'ad does not. Everywhere else a mu'ad pays at least what a tam does. | `Shemirah.literal_breaks_order` | Rav Adda bar Ahava: only the mu'ad's extra half is exempt; it still pays a tam's half. | Gemara 45b |

### Notes on the contradictions

- **C8 and 4:6.** 4:6 exempts an ox that fell on a person, which looks like a second clash
  with 5:3. The Gemara (44a) records Shmuel's reading, that it is exempt from death but
  liable for kofer, against Rav's reading that it is exempt from both. A baraita (44b)
  supports Shmuel: a mu'ad that kills unintentionally pays kofer. On Shmuel's reading,
  4:6 does not clash with 5:3, so only the clash with 4:5 is encoded.
- **C7.** "A person never pays half" is this project's formal statement of what remains of
  2:6. The reasons for the individual exemptions are the Gemara's and the Mishnah's.

## Arguments and arithmetic

| # | Mishnah | What was checked | Lean | Result |
|---|---|---|---|---|
| A1 | 2:5 | R. Tarfon's first argument and the Sages' dayo. Following the Gemara (25a), Miriam's seven days are modeled for each side's reading of the verse. | `KalVachomer.aFortiori_least`, `keren_chachamim`, `keren_rabbiTarfon`, `miriam_seven_days`, `tarfon_needs_his_reading` | Valid. The argument's conclusion is the least value that keeps the table ordered. Each side, reading the verse its own way, gets seven days for Miriam. With the Sages' reading of the verse (seven days written), R. Tarfon's rule would give fourteen, which is why he reads תסגר as the source of dayo itself. |
| A2 | 2:5 | The second argument, "keren from regel", and the Sages' identical reply. | `KalVachomer.sages_answer_needs_K`, `K_second_is_first`, `tarfon_either_reading` | The reply caps at half only if dayo caps at keren's own known measure (reading K). If it caps at the case argued from, eating and walking in the victim's domain, the cap is full and the Sages' own rule concedes (reading S). Under K the second argument is the first. On the Gemara's account of R. Tarfon it adds nothing. It does work only under S. The Gemara (24b–25a) does not take this up. |
| A3 | 3:8 | "Paying on the excess", against applying each owner's rate to his own ox's damage and setting off the debts. | `Arguments.Mutar.gap`, `agree_same_rate`, `payer_reverses` | They differ by (rate₁ − rate₂) × the smaller damage, so they agree for two tams or two mu'ads. Example: a mu'ad did 60 to a tam, and the tam did 100 to it. By the Mishnah's rule the tam's owner pays 20; by set-off the mu'ad's owner pays 10. The Gemara (33a) turns to R. Akiva without raising this. Later commentators were not checked. |
| A4 | 4:1 | R. Shimon's sums; R. Meir's order. | `Arguments.NagachArbaah.first`, `second`, `third`, `rabbiMeir_not_creditors` | R. Shimon: 100/100, then 50/50/100, then 25/25/50/100, exactly as stated (a gold dinar = 25), on the partnership reading (36a–b). R. Meir pays the last victim first. Ranking the victims as creditors by date gives the opposite order, so R. Meir needs a premise. Rava (36b) supplies it: each victim becomes a paid bailee of the ox. |
| A5 | 5:4 | Rabban Shimon ben Gamliel's reductio against the first measure. | `Arguments.DemeiVeladot.reductio` | Valid: if a woman is worth at least as much after giving birth, the first measure gives nothing. |
| A6 | 7:3 | "תשלומי שלשה": what the false witnesses to the slaughter add beyond double. | `Arguments.TashlumeiShloshah.shloshah_only_for_ox` | Five less two is three for an ox; for a sheep it is four less two, two. The case as stated covers both. The pages read (72b, 74b, 75a) quote the line without comment. "If there is no theft there is no slaughter" is a valid dependency. |
| A7 | 9:7 | "A fifth upon a fifth, until the principal is less than a perutah". | `Arguments.ChomeshAlChomesh.ends`, `within` | The chain always ends, within as many rounds as the principal has perutot. |
| A8 | 9:6 | Six cases of when he must go after the one he robbed. | `Arguments.Holech.mustGo_iff_perutah_of_principal` | One rule decides all six: he must go when at least a perutah of the principal is still owed. |
| A9 | 3:10, 6:5, 7:2, 7:4, 8:3, 8:5 | Whether one principle accounts for all fifteen rulings on acts that are also crimes. | `Arguments.KimLei.pays_iff_not_capital` | Yes: he pays exactly when the act is not a capital crime in court. Which acts are capital is this project's input (Sabbath labour, wounding a parent, killing a bound slave, slaughtering for idolatry: yes; selling on the Sabbath, striking a parent without a wound, Yom Kippur: no). |
| A10 | 7:2 / 7:4 | Two lists that look alike and rule oppositely (theft from one's father; consecration). | `Arguments.Baalut.four_or_five_iff_still_victims` | One principle sorts them: four or five is paid when, at the slaughter or sale, the animal still belonged to the one it was stolen from. |

The counts announced in 1:1 (four), 1:4 (five tam) and 8:1 (five heads) check
(`Counts.arbaah_avot`, `chamishah_tamin`, `chamishah_devarim`). The earlier modules check
the Mishnah's other claims: 1:1's comparisons among the damagers (`Avot`), the three cases
of 3:9 and why the Mishnah reads Exodus 21:35 as it does (`Shor`), and the theft and injury
rules (`Geneivah`, `Chovel`).

## Other tensions

- **O1. 8:6.** Fixed sums for each insult, then "זה הכלל: הכל לפי כבודו". The Gemara (91a)
  asks whether the rule raises or lowers the sums and concludes, from R. Akiva's reply,
  that it lowers them for the poor. No contradiction remains.
- **O2. 6:2 / 6:4.** A flock handed to a deaf-mute, imbecile or minor: the owner is liable.
  Fire sent by one: exempt in court. These clash only under a premise the Mishnah does not
  state, that handing a damager over always has the same effect. The Gemara (59b) explains
  6:4. Resh Lakish: only a coal that the minor fanned; a flame makes the sender liable. R.
  Yochanan: even a flame.
- **O3. 5:7 and the Gemara at 54a.** 5:7 says the verse names "ox or donkey" only as the
  usual case (דבר הכתוב בהווה). The Gemara still learns exclusions from those words: "ox,
  not a person; donkey, not vessels". For R. Yehuda, who makes the pit owner liable for
  vessels, Rava (54a) says the word "donkey" in the pit passage (and "sheep" in lost
  property, for everyone) remains a difficulty (קשיא). It is the one difficulty in the
  pages read that the Gemara leaves open.
- **O4. 7:5 / 7:2.** A slaughter that turned the animal into a nevelah: double only. A
  slaughter after which it was found treifa: four or five. These are consistent on the
  reading that four or five needs a slaughter valid as such. This reading was not checked
  against the Gemara.

## Disputes, which are not contradictions

Disagreement between named Tannaim is not a contradiction, and none is counted above. The
disputes are: R. Tarfon and the Sages (2:5); R. Meir and R. Yehuda (2:4, 4:9, 9:4); R. Akiva
(3:8, 8:6); R. Shimon and R. Meir (4:1); R. Meir and R. Yosi (4:4); R. Yehuda (3:1, 4:7, 6:5,
6:6, 8:3); Rebbi (5:3); Rabban Shimon ben Gamliel (3:3, 5:4); R. Eliezer (1:4, 4:9); R.
Shimon (6:2, 7:2, 7:4); the distance a fire travels (6:4); R. Yochanan ben Beroka (10:2); R.
Meir on slaves (9:2). Within one voice no contradiction was found: R. Yehuda's three days
in 2:4 fit his Sabbaths in 4:2.

## All 79 mishnayot

C = contradiction, A = argument, O = other tension, as above. Module names are the Lean
files in `BavaKama/`. "No clash found" means the mishnah was read against the rest of the
tractate and no conflict was found by this method.

| Mishnah | Opens | Result |
|---|---|---|
| 1:1 | ארבעה אבות נזיקים: השור והבור | `Avot`: what the four share, proved. Clash with 1:4 (C5). |
| 1:2 | כל שחבתי בשמירתו, הכשרתי את | Clashes with 1:4 (C5) and with 2:2 (C6). |
| 1:3 | שום כסף, ושוה כסף. בפני | No clash found. |
| 1:4 | חמשה תמין וחמשה מועדין: הבהמה | Clashes C2, C3, C4, C5. `Shor`: the tam/mu'ad table. |
| 2:1 | כיצד הרגל מועדת לשבר בדרך | `Shor`: kicking and pebbles, half. No clash. |
| 2:2 | כיצד השן מועדת לאכול את | Clash with 1:2 (C6). `Shor`. |
| 2:3 | הכלב והגדי שקפצו מראש הגג | No clash found (fits walking being mu'ad, 1:4). |
| 2:4 | איזה הוא תם, ואיזה הוא | `Shor`: R. Yehuda's three days implies R. Meir's three times. A dispute. |
| 2:5 | שור המזיק ברשות הנזק, כיצד? | Clash with 1:4 (C2). `KalVachomer`: both arguments and dayo (A1, A2). |
| 2:6 | אדם מועד לעולם, בין שוגג | Clash with six exemptions (C7). `Chovel`. |
| 3:1 | המניח את הכד ברשות הרבים | Exemption against 2:6 (C7). Fits 3:4. |
| 3:2 | השופך מים ברשות הרבים, והזק | No clash found. |
| 3:3 | המוציא את תבנו ואת קשו | No clash found; RSBG disputes. |
| 3:4 | שני קדרין שהיו מהלכין זה | No clash found; fits 3:1 (Gemara 31a). |
| 3:5 | זה בא בחביתו, וזה בא | Exemption against 2:6 (C7). |
| 3:6 | שנים שהיו מהלכין ברשות הרבים | Exemption against 2:6 (C7). |
| 3:7 | המבקע ברשות היחיד והזיק ברשות | No clash found. |
| 3:8 | שני שורים תמים שחבלו זה | The set-off rule (A3). |
| 3:9 | שור שוה מנה שנגח שור | `Shor`: the three cases computed. |
| 3:10 | יש חיב על מעשה שורו | Terminology clash with 8:5 (C12). Capital-crime principle (A9). |
| 3:11 | שור שהיה רודף אחר שור | Clash with 5:1 (C1). |
| 4:1 | שור שנגח ארבעה וחמשה שורים | R. Shimon's numbers check; R. Meir needs a premise (A4). |
| 4:2 | שור שהוא מועד למינו ואינו | No clash found; fits R. Yehuda in 2:4. |
| 4:3 | שור של ישראל שנגח שור | Clash with 1:4 (C4); the Gemara's own dilemma (C13). |
| 4:4 | שור של פקח שנגח שור | Internal clash (C9). R. Meir and R. Yosi dispute. |
| 4:5 | שור שנגח את האדם, ומת | Clashes with 1:4 (C4), 5:3 (C8), 8:2 (C10). |
| 4:6 | שור שהיה מתחכך בכתל, ונפל | See C8: Shmuel and the baraita (44a–b) read its exemption as from death only. |
| 4:7 | שור האשה, שור היתומים, שור | No clash found; R. Yehuda disputes. |
| 4:8 | שור שהוא יוצא להסקל והקדישו | No clash found. |
| 4:9 | מסרו לשומר חנם ולשואל, לנושא | R. Yehuda: a mu'ad pays less than a tam (C14). |
| 5:1 | שור שנגח את הפרה ונמצא | Clash with 3:11 (C1). |
| 5:2 | הקדר שהכניס קדרותיו לחצר בעל | No clash found; same structure as 5:3 and 6:3. |
| 5:3 | הכניס שורו לחצר בעל הבית | Clash with 4:5 (C8). Rebbi disputes. |
| 5:4 | שור שהיה מתכון לחברו, והכה | RSBG's reductio is valid (A5). |
| 5:5 | החופר בור ברשות היחיד, ופתחו | `BorVeEsh`. |
| 5:6 | בור של שני שתפין, עבר | `BorVeEsh`. |
| 5:7 | אחד שור ואחד כל בהמה | `BorVeEsh`. See O3 on the Gemara at 54a. |
| 6:1 | הכונס צאן לדיר ונעל בפניה | No clash found. |
| 6:2 | הניחה בחמה, או שמסרה לחרש | Against 6:4 only with an unstated premise (O2). |
| 6:3 | המגדיש בתוך שדה של חברו | No clash found; parallels 5:2. |
| 6:4 | השולח את הבערה ביד חרש | `BorVeEsh`. See O2. |
| 6:5 | המדליק את הגדיש, והיו בו | `BorVeEsh`. Capital-crime principle (A9). |
| 6:6 | גץ שיצא מתחת הפטיש, והזיק | No clash found; R. Yehuda disputes. |
| 7:1 | מרבה מדת תשלומי כפל ממדת | `Geneivah`. |
| 7:2 | גנב על פי שנים, וטבח | `Geneivah`. A9, A10. |
| 7:3 | גנב על פי שנים, וטבח | "Three" fits only an ox (A6). |
| 7:4 | גנב על פי שנים, וטבח | `Geneivah`. A9, A10. |
| 7:5 | מכרו חוץ מאחד ממאה שבו | No clash found with 7:2 (see O4). |
| 7:6 | היה מושכו ויוצא, ומת ברשות | No clash found. |
| 7:7 | אין מגדלין בהמה דקה בארץ | No rulings on payment; no clash found. |
| 8:1 | החובל בחברו, חיב עליו משום | `Chovel`. The count of five checks (C3). |
| 8:2 | זה חמר באדם מבשור: שהאדם | Clash with 4:5 (C10). |
| 8:3 | המכה את אביו ואת אמו | Capital-crime principle (A9). |
| 8:4 | חרש, שוטה וקטן פגיעתן רעה | `Chovel`. |
| 8:5 | המכה אביו ואמו ועשה בהן | Against 2:6 (C7) and 3:10 (C12). A9. |
| 8:6 | התוקע לחברו — נותן לו | Fixed sums against "all according to his dignity" (O1). R. Akiva disputes. |
| 8:7 | אף על פי שהוא נותן | Exemption against 2:6 (C7). |
| 9:1 | הגוזל עצים ועשאן כלים; צמר | Clash with 9:2 and 10:5 (C11). |
| 9:2 | גזל בהמה והזקינה, עבדים והזקינו | Clash with 9:1 (C11). R. Meir disputes on slaves. |
| 9:3 | נתן לאמנין לתקן, וקלקלו  | No clash found. |
| 9:4 | הנותן צמר לצבע והקדיחתו יורה | No clash found; R. Meir and R. Yehuda dispute. |
| 9:5 | הגוזל את חברו שוה פרוטה | No clash found; fits 9:6. |
| 9:6 | נתן לו את הקרן, ולא | One rule decides all six cases (A8). |
| 9:7 | נתן לו את הקרן, ונשבע | The chain of fifths ends (A7). |
| 9:8 | היכן פקדוני? אמר לו: נגנב | No clash found; fits 7:4. |
| 9:9 | הגוזל את אביו ונשבע לו | No clash found. |
| 9:10 | האומר לבנו: קונם אי אתה | No clash found. |
| 9:11 | הגוזל את הגר ונשבע לו | No clash found. |
| 9:12 | נתן את הכסף לאנשי משמר | No clash found. |
| 10:1 | הגוזל ומאכיל את בניו, והניח | No clash found. |
| 10:2 | נטלו מוכסין את חמורו ונתנו | No clash found; R. Yochanan ben Beroka disputes. |
| 10:3 | המכיר כליו וספריו ביד אחר | No clash found. |
| 10:4 | זה בא בחביתו של יין | No clash found. |
| 10:5 | הגוזל שדה מחברו, ונטלוה מסיקין | Clash with 9:1 (C11). |
| 10:6 | הגוזל את חברו, או שלוה | No clash found. |
| 10:7 | האומר לחברו: גזלתיך, הלויתני, הפקדת | No clash found. |
| 10:8 | הגונב טלה מן העדר והחזירו | No clash found. |
| 10:9 | אין לוקחין מן הרועים צמר | No clash found. |
| 10:10 | מוכין שהכובס מוציא — הרי | No clash found. |

## Gemara pages read

4a, 5a, 6b, 7a, 9b, 10a, 13b, 14a, 15a, 15b, 16a, 16b, 24b, 25a, 26a, 27a, 27b, 28a, 28b,
31a, 31b, 32a, 32b, 33a, 33b, 34b, 35a, 35b, 36a, 36b, 38a, 39a, 39b, 41a, 44a, 44b, 45b,
46a, 47b, 48a, 48b, 49a, 52a, 54a, 54b, 59b, 60a, 72b, 74b, 75a, 87a, 90b, 91a, 93b, 94a,
96b, 117b; Rashi on 33a. All are Sefaria's text (William Davidson edition for the English).
