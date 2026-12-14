"""The Mishnah three ways: the Vilna Mishnah against the copy the Bavli embeds and the copy the
Yerushalmi embeds, every tractate. Every difference is listed; differences in a number (a
"conflicting figure", in Lexifina's terms) are flagged for reading."""
import sys, os, json, re, difflib, collections
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
import refs

DATA, OUT = sys.argv[1], sys.argv[2]
T = json.load(open(os.path.join(HERE, "tractates.json")))
NIKUD = re.compile(r"[֑-ׇ]")

def text_of(kind, title):
    f = f"{DATA}/{kind}/{title}.json"
    return json.load(open(f, encoding="utf-8"))["versions"][0]["text"] if os.path.exists(f) else None

def toks(s):
    s = NIKUD.sub("", re.sub(r"<[^>]+>", " ", s)).replace("־", " ")
    return [w for w in s.split() if re.sub(r"[^א-ת]", "", w)]

ABBR = {"ר'": "רבי", "ר\"מ": "רבי מאיר", "ר\"י": "רבי יהודה", "ר\"ש": "רבי שמעון", "ר\"א": "רבי אליעזר",
        "ר\"ע": "רבי עקיבא", "רשב\"ג": "רבן שמעון בן גמליאל", "אומ'": "אומר", "בעה\"ב": "בעל הבית",
        "ב\"ד": "בית דין", "ע\"פ": "על פי", "אפי'": "אפילו", "וכו'": "", "כו'": "", "ר\"ט": "רבי טרפון",
        "רה\"ר": "רשות הרבים", "רה\"י": "רשות היחיד", "ה\"ז": "הרי זה", "ה\"א": "הרי אלו", "ת\"ק": "תנא קמא",
        "י\"ט": "יום טוב", "יו\"ט": "יום טוב", "ר\"ג": "רבן גמליאל", "ראב\"ע": "רבי אלעזר בן עזריה",
        "אע\"פ": "אף על פי", "אא\"כ": "אלא אם כן", "א\"ל": "אמר לו", "א\"ר": "אמר רבי", "ע\"מ": "על מנת",
        "חש\"ו": "חרש שוטה וקטן", "נ\"ש": "נזק שלם", "חכ\"א": "חכמים אומרים", "וחכ\"א": "וחכמים אומרים",
        "ע\"ז": "עבודה זרה", "אח\"כ": "אחר כך", "א\"י": "ארץ ישראל", "א\"כ": "אם כן", "וגו'": "וגומר",
        "ב\"ש": "בית שמאי", "ב\"ה": "בית הלל", "בש\"א": "בית שמאי אומרים", "בה\"א": "בית הלל אומרים",
        "וב\"ה": "ובית הלל", "מ\"מ": "מכל מקום", "ע\"ג": "על גבי", "כ\"ג": "כהן גדול", "ש\"צ": "שליח צבור",
        "ק\"ש": "קריאת שמע", "ב\"א": "בני אדם", "ה\"ה": "הרי הוא"}
NUMW = {"אחד": 1, "אחת": 1, "שנים": 2, "שתים": 2, "שני": 2, "שתי": 2, "שלשה": 3, "שלש": 3, "שלשת": 3,
        "ארבעה": 4, "ארבע": 4, "ארבעת": 4, "חמשה": 5, "חמש": 5, "חמשת": 5, "ששה": 6, "שש": 6, "ששת": 6,
        "שבעה": 7, "שבע": 7, "שבעת": 7, "שמונה": 8, "שמנה": 8, "שמונת": 8, "תשעה": 9, "תשע": 9, "תשעת": 9,
        "עשרה": 10, "עשר": 10, "עשרת": 10, "עשרים": 20, "שלשים": 30, "ארבעים": 40, "חמשים": 50,
        "ששים": 60, "שבעים": 70, "שמונים": 80, "תשעים": 90, "מאה": 100, "מאתים": 200, "אלף": 1000,
        "אלפים": 2000, "מנה": "maneh", "סלע": "sela", "סלעים": "sela", "זוז": "zuz", "דינר": "dinar",
        "דינרין": "dinar", "פרוטה": "perutah", "שקל": "shekel", "שקלים": "shekel", "טפח": "tefach",
        "טפחים": "tefach", "אמה": "amah", "אמות": "amah", "סאה": "seah", "סאין": "seah", "לוג": "log"}
GER = {"א": 1, "ב": 2, "ג": 3, "ד": 4, "ה": 5, "ו": 6, "ז": 7, "ח": 8, "ט": 9, "י": 10, "כ": 20, "ל": 30, "מ": 40, "נ": 50, "ק": 100}

def expand(ws):
    out = []
    for w in ws:
        c = refs.clean(w).replace("״", '"').replace("׳", "'")
        e = ABBR.get(c)
        if e is None and re.fullmatch(r"[ובלמש]?ה\"[אב]|[ובלמש]?רה\"[רי]", c): e = None
        if e is None: out.append(c)
        elif e: out += e.split()
    return [x for x in out if re.sub(r"[^א-ת]", "", x)]

def key(w): return refs.norm1(w)
def figure(w):
    """The number or unit a word names, if any (prefix ו/ש/ב/ל/מ allowed)."""
    c = re.sub(r"['\"]", "", refs.clean(w))
    for v in (c, c[1:] if len(c) > 2 and c[0] in "ובלמשה" else None):
        if v and v in NUMW: return NUMW[v]
    m = re.fullmatch(r"[ובלמש]?([א-ק])'", refs.clean(w).replace("׳", "'"))
    if m and m.group(1) in GER: return GER[m.group(1)]
    return None

# ------------------------------------------------------------ the three texts
def vilna(t):
    ws = []
    for c, ch in enumerate(text_of("mishnah", "Mishnah " + t) or [], 1):
        for m, s in enumerate(ch, 1):
            ws += [(w, f"{c}:{m}") for w in toks(s)]
    return ws

def bavli_mishnah(t):
    txt = text_of("bavli", t)
    if not txt: return []
    stream, start = [], True
    for i, a in enumerate(txt):
        for j, seg in enumerate(a or [], 1):
            loc = f"{i // 2 + 1}{'ab'[i % 2]}:{j}"
            if start and re.sub(r"<[^>]+>", "", seg).strip():
                seg = "<big><strong>מתני׳</strong></big> " + seg; start = False
            if "הדרן" in seg: start = True; continue
            seg = seg.replace("<big><strong>מתני׳</strong></big>", " @M ").replace("<big><strong>גמ׳</strong></big>", " @G ")
            for w in re.sub(r"<[^>]+>", " ", seg).split(): stream.append((w, loc))
    out, inm = [], False
    for w, loc in stream:
        if w == "@M": inm = True; continue
        if w == "@G": inm = False; continue
        if inm and re.sub(r"[^א-ת]", "", w): out.append((w, loc))
    return out

def yer_mishnah(t):
    txt = text_of("yer", "Jerusalem Talmud " + t)
    if not txt: return []
    out = []
    for c, ch in enumerate(txt, 1):
        for h, hal in enumerate(ch, 1):
            if not hal: continue
            s = NIKUD.sub("", re.sub(r"<[^>]+>", " ", hal[0]))
            if not s.strip().startswith("משנה"): continue
            s = re.sub(r"^\s*משנה\s*:?", "", s.strip())
            s = re.sub(r"\([^()]*\)", " ", s)          # Guggenheimer: (deleted words)
            s = s.replace("[", " ").replace("]", " ")    # [added words] kept
            out += [(w, f"{c}:{h}") for w in toks(s)]
    return out

# ------------------------------------------------------------ compare
def classify(v, b):
    if [key(w) for w in v] == [key(w) for w in b]: return "abbreviation"
    k2 = lambda w: re.sub(r"[הא]$", "ה", re.sub(r"[מנ]$", "נ", key(w)))
    if [k2(w) for w in v] == [k2(w) for w in b]: return "ending"
    k3 = lambda w: re.sub(r"^[השד]", "", k2(w)) if len(k2(w)) > 2 else k2(w)
    if [k3(w) for w in v] == [k3(w) for w in b]: return "article/prefix"
    fv = [figure(w) for w in v if figure(w) is not None]; fb = [figure(w) for w in b if figure(w) is not None]
    if (fv or fb) and fv != fb: return "FIGURE"
    if not v or not b: return "omitted/added"
    return "wording"

def compare(A, B):
    a = expand([w for w, _ in A]); b = expand([w for w, _ in B])
    # keep locations after expansion
    al = [];
    for w, loc in A: al += [loc] * max(1, len(expand([w])))
    bl = []
    for w, loc in B: bl += [loc] * max(1, len(expand([w])))
    sm = difflib.SequenceMatcher(None, [key(w) for w in a], [key(w) for w in b], autojunk=False)
    eq = sum(i2 - i1 for t, i1, i2, j1, j2 in sm.get_opcodes() if t == "equal")
    diffs = []
    for t, i1, i2, j1, j2 in sm.get_opcodes():
        if t == "equal": continue
        v, w = a[i1:i2], b[j1:j2]
        if len(v) > 40 or len(w) > 40:
            diffs.append({"class": "block", "vilna_n": len(v), "other_n": len(w),
                          "at": al[i1] if i1 < len(al) else "", "where": bl[j1] if j1 < len(bl) else ""})
            continue
        diffs.append({"class": classify(v, w), "vilna": " ".join(v), "other": " ".join(w),
                      "at": al[i1] if i1 < len(al) else (al[-1] if al else ""), "where": bl[j1] if j1 < len(bl) else (bl[-1] if bl else "")})
    return len(a), eq, diffs

def main():
    res = {}
    tot = collections.Counter()
    for mt in T["mish"]:
        t = mt.replace("Mishnah ", "")
        V = vilna(t)
        for other, fn in (("bavli", bavli_mishnah), ("yer", yer_mishnah)):
            bt = {"Ta'anit": "Taanit"}.get(t, t)
            O = fn(bt)
            if not O or len(O) < 0.3 * len(V): continue
            n, eq, diffs = compare(V, O)
            res[f"{other}|{t}"] = {"words": n, "equal": eq, "other_words": len(O), "diffs": diffs}
            for d in diffs: tot[(other, d["class"])] += 1
            tot[(other, "tractates")] += 1; tot[(other, "words")] += n; tot[(other, "equal")] += eq
        print(t, file=sys.stderr, flush=True)
    json.dump(res, open(OUT, "w", encoding="utf-8"), ensure_ascii=False)
    for k in sorted(tot): print(*k, tot[k])

main()
