"""Final triage of the Mishnah-vs-Bavli differences (after mishnah_classify.py)."""
import sys, json, collections
o = json.load(open(sys.argv[1], encoding="utf-8"))
NOTABLE = {
    ("4:5", "", "מאה"): "figure: 'יפה מנה' (Vilna Mishnah) vs 'יפה מאה מנה' (Bavli, Kaufmann)",
    ("9:7", "פחות", ""): "threshold wording: 'פחות משוה פרוטה' vs 'משוה פרוטה'",
    ("9:7", "", "או"): "verse quotation: Bavli's copy adds 'או' before 'בפקדון' (Lev 5:21)",
    ("9:9", "", "ואשם"): "legal content: Bavli adds 'ואשם' – read literally, the guilt-offering is paid to the heirs",
}
for x in o:
    v, b, m = x["vilna"], x["bavli"], x["mishnah"]
    if not v and b == "מתני׳": t = "tool artifact (chapter marker the extractor inserted)"
    elif b == "(או)": t = "editorial bracket in the web edition"
    elif "עובד כוכבים" in v: t = "censorship substitution (עובד כוכבים / כנעני)"
    elif (m, v, b) in NOTABLE: t = "NOTABLE"; x["note"] = NOTABLE[(m, v, b)]
    elif m == "8:1" and "ושלחה ידה" in v: t = "NOTABLE"; x["note"] = "prooftext 'שנאמר ושלחה ידה...' absent from the Bavli's copy"
    elif m == "3:7" and "רשות" in v: t = "order of cases (same set of cases)"
    elif x["class"] in ("abbreviation", "ending (ים/ין, ה/א)", "article/prefix"): t = "orthography: " + x["class"]
    else: t = "same meaning (grammar, gender, word choice, a small word)"
    x["triage"] = t
c = collections.Counter(x["triage"] for x in o)
for k, n in c.most_common(): print(n, k)
for x in o:
    if x["triage"] == "NOTABLE": print(x["mishnah"], x["where"], x["note"])
json.dump(o, open(sys.argv[1], "w", encoding="utf-8"), ensure_ascii=False, indent=0)
with open(sys.argv[2], "w", encoding="utf-8") as f:
    f.write("mishnah\tbavli_location\tvilna_mishnah\tbavli\ttriage\n")
    for x in o:
        f.write(f"{x['mishnah']}\t{x['where']}\t{x['vilna']}\t{x['bavli']}\t{x.get('note', x['triage'])}\n")
