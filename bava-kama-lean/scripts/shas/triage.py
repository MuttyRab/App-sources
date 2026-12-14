"""Final triage of every reference fault: what the reading decided, by rule or by hand."""
import json, sys, collections
R = [json.loads(l) for l in open(sys.argv[1], encoding="utf-8")]
# read by hand (see the report): real misprints / misdirected citations
REAL = {
 # verse citations, editorial brackets
 ("mishnah", "Mishnah Sanhedrin", "6:1"): "cites Lev 24:4 for 'הוצא את המקלל' (24:14)",
 ("mishnah", "Mishnah Sanhedrin", "2:4"): "cites Deut 17:16 for 'והיתה עמו וקרא בו' (17:19)",
 ("mishnah", "Mishnah Sanhedrin", "2:5"): "cites Deut 17:16 for 'שום תשים עליך מלך' (17:15)",
 ("mishnah", "Mishnah Sanhedrin", "10:6"): "cites Deut 13:16 for 'והיתה תל עולם' (13:17)",
 ("mishnah", "Mishnah Avodah Zarah", "3:5"): "cites Deut 7:12 for 'אלהיהם על ההרים' (12:2)",
 ("mishnah", "Mishnah Sotah", "1:8"): "cites II Sam 16 for 'ויגנוב אבשלום' (15:6)",
 ("bavli", "Sanhedrin", "32b:4"): "cites Deut 16:21 for 'צדק צדק תרדף' (16:20)",
 ("bavli", "Sanhedrin", "56b:10"): "cites Hos 5:12 for 'עשוק אפרים' (5:11)",
 ("bavli", "Keritot", "26a:17"): "cites Num 35:34 for 'ולארץ לא יכופר' (35:33)",
 ("bavli", "Bekhorot", "6a:22"): "cites Lev 18 for 'אך את זה לא תאכלו' (11:4)",
 ("bavli", "Niddah", "63a:8"): "cites Micah 3 for 'ויעבור מלכם לפניהם' (2:13)",
}
def cls(r):
    k, st = r["kind"], r["status"]
    if st in ("ok", "ok1"): return "pass"
    if st == "decalogue-division": return "convention: Decalogue verse division"
    if k == "prose": return "pass" if st == "ok" else "unchecked"
    key = (r["corpus"], r["tractate"], r["loc"])
    if k in ("verse", "chapter"):
        if st == "outside-tanakh": return "real: Talmud text cites a book outside the Tanakh"
        if st in ("no-such-chapter", "no-such-verse", "malformed-numeral"):
            if r.get("ibid"): return "unchecked: ibid"
            if r["raw"] in ("(ויקרא ס)",): return "unclear: 'ס' likely 'סוף' (end of the book)"
            return "real: misprinted chapter or verse number"
        if st == "no-quote": return "unchecked: no words beside the citation"
        if r.get("ibid"): return "unchecked: ibid"
        if key in REAL: return "real: misdirected citation"
        if (r["book"], r["ch"]) in (("Exodus", 20), ("Deuteronomy", 5)) and r.get("found") and r["found"][:2] == [r["book"], r["ch"]]:
            return "convention: Decalogue chapter numbering"
        if r["corpus"] in ("bavli", "mishnah"): return "intended or extraction (read): exegesis, naming, paraphrase, spelling"
        return "candidate (unread): " + r.get("where", "?")
    if k in ("talmud", "mishnah"):
        return None  # handled below
    return "other"
PAGE = {
 ("rashi", "Shabbat", "32b:1:1"): "real: page past the end (Chagigah ends 27a)",
 ("tosafot", "Shabbat", "89b:9:2"): "real: page past the end (Meilah ends 22a)",
 ("tosafot", "Rosh Hashanah", "28a:13:1"): "real: page past the end (Yevamot ends 122b; 103b fits)",
 ("tosafot", "Shabbat", "9a:7:1"): "real: impossible page numeral 'פמ'",
 ("tosafot", "Shabbat", "9b:1:1"): "real: impossible page numeral 'צפ'",
 ("tosafot", "Eruvin", "80b:18:1"): "real: impossible page numeral 'פנ'",
 ("tosafot", "Bava Metzia", "5a:15:1"): "real: page number missing",
 ("tosafot", "Niddah", "50a:15:1"): "real: page number missing",
 ("tosafot", "Shabbat", "75a:6:1"): "real: no such Mishnah chapter (Kilayim has 9)",
 ("tosafot", "Shabbat", "83a:6:1"): "real: no such Mishnah chapter ('פ\"ר' = 200)",
 ("tosafot", "Shabbat", "85b:3:1"): "real: no such mishnah ('משנה נ' = 50)",
 ("rashi", "Kiddushin", "64a:7:3"): "real: 'לעיל' (earlier) points to a later page (66b)",
 ("tosafot", "Shabbat", "54a:4:1"): "real: 'לקמן' (later) points to an earlier page; 23b for 63b",
 ("tosafot", "Zevachim", "61b:8:1"): "real: 'לקמן' and 'לעיל' point the wrong way",
}
NOISE = {"(עודף)", "(כרה פ\"ח משנה ז)", "(תזריע יולדת פרק ד מ\"ג)", "(תמיד כט. מדות פ\"ג מ\"ח)",
         "(דף כח. פרק א מ\"ד)", "(פרק שני מ\"ו)", "(פ\"ט משנה ו\"ז)", "(ועין תוספות יום טוב בבא בתרא פרק ט משנה ב)",
         "(מאי טעמא)"}
out = collections.Counter()
rows = []
for r in R:
    c = cls(r)
    if c is None:
        if r["status"] == "ok": c = "pass"
        elif r["raw"] in NOISE: c = "extraction noise"
        else: c = PAGE.get((r["corpus"], r["tractate"], r["loc"]), "unresolved: page not in the tractates named nearby (read context)")
    r["triage"] = c
    out[(r["corpus"], r["kind"], c)] += 1
    if not c.startswith("pass"): rows.append(r)
json.dump(rows, open(sys.argv[2], "w", encoding="utf-8"), ensure_ascii=False, indent=0)
for k in sorted(out): print(*k, out[k], sep=" | ")
