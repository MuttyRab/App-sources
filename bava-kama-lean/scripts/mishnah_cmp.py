"""Compare the Vilna Mishnah (public domain) with the Mishnah text the Bavli embeds."""
import sys, os, re, json, difflib, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import load, refs

def toks(s):
    s = re.sub(r"<[^>]+>", " ", s).replace("־", " ")
    return [w for w in s.split() if re.sub(r"[^א-ת]", "", w)]

# the Bavli's Mishnah sections
text = []
chapter_start = True        # 2a opens chapter 1; each "הדרן" ends one
for a, i, t in load.bavli():
    if chapter_start and re.sub(r"<[^>]+>", "", t).strip():
        t = "<big><strong>מתני׳</strong></big> " + t; chapter_start = False
    if "הדרן" in t:
        chapter_start = True; continue
    t = t.replace("<big><strong>מתני׳</strong></big>", " @M ").replace("<big><strong>גמ׳</strong></big>", " @G ")
    t = re.sub(r"<[^>]+>", " ", t)
    for w in t.split(): text.append((w, f"{a}:{i}"))
sections, cur, inm = [], None, False
for w, loc in text:
    if w == "@M":
        cur = {"start": loc, "words": []}; sections.append(cur); inm = True; continue
    if w == "@G": inm = False; continue
    if inm and re.sub(r"[^א-ת]", "", w): cur["words"].append((w, loc))

vil = json.load(open(f"{load.BASE}/mishnah/vilna.json", encoding="utf-8"))["versions"][0]["text"]
mwords = []
for c, ch in enumerate(vil, 1):
    for m, s in enumerate(ch, 1):
        for w in toks(s): mwords.append((w, f"{c}:{m}"))

ABBR = {"ר'": "רבי", "ר\"מ": "רבי מאיר", "ר\"י": "רבי יהודה", "ר\"ש": "רבי שמעון", "ר\"א": "רבי אליעזר",
        "ר\"ע": "רבי עקיבא", "רשב\"ג": "רבן שמעון בן גמליאל", "אומ'": "אומר", "בעה\"ב": "בעל הבית",
        "ב\"ד": "בית דין", "ע\"פ": "על פי", "אפי'": "אפילו", "וכו'": "", "כו'": "", "ר\"ט": "רבי טרפון",
        "רה\"ר": "רשות הרבים", "רה\"י": "רשות היחיד", "ה\"ז": "הרי זה", "ה\"א": "הרי אלו", "ש\"ח": "שומר חנם",
        "ת\"ק": "תנא קמא", "י\"ט": "יום טוב", "יו\"ט": "יום טוב", "ר\"ג": "רבן גמליאל", "ראב\"ע": "רבי אלעזר בן עזריה",
        "ה\"ה": "הרי הוא", "ש\"ש": "שומר שכר", "ב\"א": "בני אדם", "אע\"פ": "אף על פי", "אא\"כ": "אלא אם כן",
        "ע\"ש": "ערב שבת", "וע\"ש": "וערב שבת"}
def expand(ws):
    out = []
    for w, loc in ws:
        c = refs.clean(w).replace("״", '"').replace("׳", "'")
        e = ABBR.get(c)
        if e is None: out.append((w, loc))
        else: out += [(x, loc) for x in e.split()]
    return out
def key(w):
    return refs.norm1(w)

B = expand([x for s in sections for x in s["words"]])
M = expand(mwords)
bk = [key(w) for w, _ in B]; mk = [key(w) for w, _ in M]
sm = difflib.SequenceMatcher(None, mk, bk, autojunk=False)
ops = [op for op in sm.get_opcodes() if op[0] != "equal"]
same_letters = sum(1 for (w1, _), (w2, _) in zip(M, B) if False)
out = []
for tag, i1, i2, j1, j2 in ops:
    out.append({"tag": tag, "mishnah": M[i1][1] if i1 < len(M) else M[-1][1],
                "vilna": " ".join(w for w, _ in M[i1:i2]), "bavli": " ".join(w for w, _ in B[j1:j2]),
                "where": B[j1][1] if j1 < len(B) else B[-1][1]})
json.dump(out, open(sys.argv[1], "w", encoding="utf-8"), ensure_ascii=False, indent=0)
eq = sum(i2 - i1 for t, i1, i2, j1, j2 in sm.get_opcodes() if t == "equal")
print("sections", len(sections), "bavli words", len(B), "vilna words", len(M), "equal", eq, "diff ops", len(ops))
print(collections.Counter(o["tag"] for o in out))
# exact-letter differences inside equal blocks (spelling only)
sp = 0
for t, i1, i2, j1, j2 in sm.get_opcodes():
    if t == "equal":
        for a, b in zip(M[i1:i2], B[j1:j2]):
            if re.sub(r"[^א-ת]", "", a[0]) != re.sub(r"[^א-ת]", "", b[0]): sp += 1
print("spelling-only differences (same at the ו/י-blind level):", sp)
