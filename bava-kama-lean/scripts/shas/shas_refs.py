"""Every reference in Mishnah, Bavli, Yerushalmi, Rashi, Tosafot and Bartenura, checked.

Reference kinds, as Lexifina had kinds of cross-reference:
  verse    a printed citation of a verse: "(שמות כא, כח)", "(שמות ל״ד:כ״ה)", "(שם ט, ח)"
  chapter  a printed citation of a chapter only: "(ויקרא כד)"
  talmud   a printed reference to a Bavli page: "(שבת דף לה.)", "(לקמן דף ס:)", "(שם דף ג)"
  mishnah  a printed reference to a Mishnah: "(פ"ג מ"ו)", "(פרה פ"ח מ"ו)"
  prose    a verse quoted after a formula ("דכתיב", "שנאמר" ...) with no printed citation
Output: one JSON object per line.
"""
import sys, os, json, re, glob, collections
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
import load, refs
from refs import clean, norm1, heb_num, heb_canon, quote_tokens, FINAL

DATA = sys.argv[1]
OUT = sys.argv[2]
T = json.load(open(os.path.join(HERE, "tractates.json")))
HE = json.load(open(os.path.join(HERE, "hetitles.json"), encoding="utf-8"))

NIKUD = re.compile(r"[֑-ׇ]")
def plain(s):
    s = re.sub(r"<[^>]+>", " ", s)
    s = s.replace("&nbsp;", " ").replace("־", " ")
    return NIKUD.sub("", s)

# ---------------------------------------------------------------- books of the Tanakh
BOOKS_HE = dict(load.HEB)
BOOKS_HE.update({"תהילים": "Psalms", "ישעיה": "Isaiah", "ירמיה": "Jeremiah", "דה\"א": "I_Chronicles",
                 "דה\"ב": "II_Chronicles", "ד\"ה א": "I_Chronicles", "ד\"ה ב": "II_Chronicles",
                 "שמואל א'": "I_Samuel", "שמואל ב'": "II_Samuel", "מלכים א'": "I_Kings", "מלכים ב'": "II_Kings",
                 "דברי הימים א'": "I_Chronicles", "דברי הימים ב'": "II_Chronicles", "ש\"א": "I_Samuel",
                 "ש\"ב": "II_Samuel", "מ\"א": "I_Kings", "מ\"ב": "II_Kings", "שה\"ש": "Song_of_Songs",
                 "שיר השירים": "Song_of_Songs", "בן סירא": None})
def book_of(name):
    name = name.replace("״", '"').replace("׳", "'").strip().rstrip(",")
    if name in BOOKS_HE: return True, BOOKS_HE[name]
    n2 = name.rstrip("'")
    if n2 in BOOKS_HE: return True, BOOKS_HE[n2]
    return False, None

# ---------------------------------------------------------------- tractates
def tnorm(s):
    s = s.replace("״", '"').replace("׳", "'")
    return re.sub(r"[וי]", "", s)

class Names(dict):
    """Exact names first; a spelling-blind key only where it is unambiguous."""
    def __init__(self):
        super().__init__(); self.loose = collections.defaultdict(set)
    def add(self, name, val):
        self[name.replace("״", '"').replace("׳", "'")] = val; self.loose[tnorm(name)].add(val)
    def get(self, name, default=None):
        name = name.replace("״", '"').replace("׳", "'")
        if dict.__contains__(self, name): return dict.__getitem__(self, name)
        vals = self.loose.get(tnorm(name), set())
        return next(iter(vals)) if len(vals) == 1 else default
    def __contains__(self, name): return self.get(name) is not None
    def exact(self, name): return dict.__contains__(self, name.replace("״", '"').replace("׳", "'"))
BAVLI_HE = Names()
for t in T["bavli"]:
    BAVLI_HE.add(HE[t], t)
for ab, t in {"ב\"ק": "Bava Kamma", "ב\"מ": "Bava Metzia", "ב\"ב": "Bava Batra", "ע\"ז": "Avodah Zarah",
              "ר\"ה": "Rosh Hashanah", "מו\"ק": "Moed Katan", "ערובין": "Eruvin", "חלין": "Chullin",
              "סכה": "Sukkah", "גטין": "Gittin", "כתבות": "Ketubot", "בכרות": "Bekhorot",
              "כרתות": "Keritot", "סטה": "Sotah", "מגלה": "Megillah", "נידה": "Niddah",
              "עבודת כוכבים": "Avodah Zarah", "עכו\"ם": "Avodah Zarah", "תעניות": "Taanit",
              "שחיטת קדשים": "Zevachim", "שחיטת חולין": "Chullin", "נזירות": "Nazir", "ביצה": "Beitzah",
              "יום טוב": "Beitzah", "קדשים": "Zevachim"}.items():
    BAVLI_HE.add(ab, t)
MISH_HE = Names()
for t in T["mish"]:
    MISH_HE.add(HE[t].replace("משנה ", ""), t)
MISH_HE.add("אבות", "Pirkei Avot")
for ab, t in {"ב\"ק": "Mishnah Bava Kamma", "ב\"מ": "Mishnah Bava Metzia", "ב\"ב": "Mishnah Bava Batra",
              "ע\"ז": "Mishnah Avodah Zarah", "ר\"ה": "Mishnah Rosh Hashanah", "מו\"ק": "Mishnah Moed Katan",
              "סכה": "Mishnah Sukkah", "ערובין": "Mishnah Eruvin", "חלין": "Mishnah Chullin",
              "גטין": "Mishnah Gittin", "תענית": "Mishnah Ta'anit", "מקואות": "Mishnah Mikvaot",
              "טבול יום": "Mishnah Tevul Yom", "עוקצין": "Mishnah Oktzin", "זבין": "Mishnah Zavim",
              "מע\"ש": "Mishnah Maaser Sheni", "מ\"ש": "Mishnah Maaser Sheni", "מעשר שני": "Mishnah Maaser Sheni",
              "מדות": "Mishnah Middot"}.items():
    MISH_HE.add(ab, t)
# chapter names (פרק העור והרוטב -> Chullin) from Sefaria's index
CHAPTERS = []
for t, chs in json.load(open(os.path.join(HERE, "chapters.json"), encoding="utf-8")).items():
    if t not in T["bavli"]: continue
    for c in chs:
        for nm in c["he"]:
            ws = [tnorm(w) for w in nm.split()]
            if len(ws) >= 1 and len("".join(ws)) >= 4: CHAPTERS.append((ws, t))

def flat(t, path=()):
    if isinstance(t, str): yield path, t
    elif isinstance(t, list):
        for i, x in enumerate(t):
            yield from flat(x, path + (i,))

def amud_name(i): return f"{i // 2 + 1}{'ab'[i % 2]}"

def text_of(kind, title):
    f = f"{DATA}/{kind}/{title}.json"
    if not os.path.exists(f): return None
    return json.load(open(f, encoding="utf-8"))["versions"][0]["text"]

# Bavli page ranges: first and last amud with text
BAVLI_RANGE = {}
BAVLI_PAGES = {}
for t in T["bavli"]:
    txt = text_of("bavli", t)
    have = [i for i, a in enumerate(txt) if a and any(s.strip() for s in a)]
    BAVLI_RANGE[t] = (have[0], have[-1])
    BAVLI_PAGES[t] = txt
MISH_SHAPE = {}
for t in T["mish"]:
    MISH_SHAPE[t] = [len(c) for c in text_of("mishnah", t)]

# ---------------------------------------------------------------- Tanakh
verses, counts = refs.tanakh()
IX = refs.Index(verses)

def n1(ws): return [norm1(w) for w in ws]

def before_tokens(words):
    """Words just before a citation that may end a quotation, nearest last."""
    rev = quote_tokens(list(reversed(words)))
    return list(reversed(rev))

def suffix_run(q, vt):
    """Largest m: q[-m:] is a contiguous run in vt (first word of the run tolerant)."""
    best = 0
    for m in range(len(q), 0, -1):
        k, at = refs.best_run(q[-m:], vt)
        if k == m: return m
    return best

def match_verse(ref, before, after):
    """(k, side, words): the longest run of the verse among the words around the citation.
    Touching the bracket is preferred; a run a few words away (after a translation or a
    comment) counts too, and is marked "near"."""
    best = (0, "", [])
    for form in IX.t1[ref]:
        ka, _ = refs.best_run(n1(after), form) if after else (0, -1)
        if ka > best[0]: best = (ka, "after", after[:ka])
        kb = suffix_run(n1(before), form) if before else 0
        if kb > best[0]: best = (kb, "before", before[len(before) - kb:])
    if best[0] >= 2: return best
    for side, ws in (("near-before", before), ("near-after", after)):
        for st in range(len(ws)):
            for form in IX.t1[ref]:
                k, at = refs.best_run(n1(ws[st:]), form)
                if k > best[0] and k >= 2: best = (k, side, ws[st:st + k])
    return best

DECALOGUE = {("Exodus", 20): range(2, 18), ("Deuteronomy", 5): range(6, 22)}
def decalogue_alt(book, ch, before, after):
    """A quote found elsewhere inside the Ten Commandments, where editions divide verses two ways."""
    rng = DECALOGUE.get((book, ch))
    if not rng: return None
    for v in rng:
        k, side, ws = match_verse((book, ch, v), before, after)
        if k >= 2: return v, ws
    return None

def classify_verse(book, ch, v, before, after):
    """Status of a chapter-and-verse citation."""
    if not (1 <= ch <= len(counts[book])): return {"status": "no-such-chapter"}
    if not (1 <= v <= counts[book][ch - 1]): return {"status": "no-such-verse", "chlen": counts[book][ch - 1]}
    if not before and not after: return {"status": "no-quote"}
    k, side, ws = match_verse((book, ch, v), before, after)
    if k >= 2: return {"status": "ok", "k": k, "side": side, "words": ws}
    alt = decalogue_alt(book, ch, before, after) if (book, ch) in DECALOGUE and v in DECALOGUE[(book, ch)] else None
    if alt: return {"status": "decalogue-division", "found_v": alt[0], "alt_words": alt[1]}
    if k == 1: return {"status": "ok1", "k": 1, "side": side, "words": ws}
    return {"status": "miss"}

def classify_chapter(book, ch, before, after):
    if not (1 <= ch <= len(counts[book])): return {"status": "no-such-chapter"}
    if not before and not after: return {"status": "no-quote"}
    best = (0, None, "", [])
    for v in range(1, counts[book][ch - 1] + 1):
        k, side, ws = match_verse((book, ch, v), before, after)
        if k > best[0]: best = (k, v, side, ws)
    k, v, side, ws = best
    if k >= 2: return {"status": "ok", "k": k, "v": v, "side": side, "words": ws}
    if k == 1: return {"status": "ok1", "k": 1, "v": v, "side": side, "words": ws}
    return {"status": "miss"}

def triage_miss(r, before, after, book, ch, v):
    """Where else the quoted words are: the next or previous verse, the chapter, elsewhere."""
    cands = []
    for q in (after, before):
        if len(q) >= 2:
            for k, ref in IX.search(n1(q[:4]) if q is after else n1(q[-4:]))[:5]:
                cands.append((k, ref))
    cands.sort(key=lambda x: -x[0])
    if not cands: r["where"] = "nowhere"; return
    k, ref = cands[0]
    r["found"] = list(ref)
    if ref[0] == book and ref[1] == ch and v and abs(ref[2] - v) == 1: r["where"] = "adjacent verse"
    elif ref[0] == book and ref[1] == ch: r["where"] = "same chapter"
    elif ref[0] == book: r["where"] = "same book, other chapter"
    else: r["where"] = "other book"

# ---------------------------------------------------------------- parsing citations
NUM = r"[א-ת\"'׳״]{1,6}"
RE_VERSE = re.compile(rf"^(?P<book>.+?)\s+(?P<ch>{NUM})\s*[,:]\s*(?P<v>{NUM})$")
RE_CHAP = re.compile(rf"^(?P<book>.+?)\s+(?P<ch>{NUM})$")
RE_DAF = re.compile(rf"^(?P<dir>לקמן|לעיל|כדלקמן|כדלעיל)?\s*(?:(?:ב?מסכת|במס')\s+)?(?P<tr>[^()]*?)\s*(?:דף|ד'|ד׳)?\s*(?P<daf>{NUM})\s*(?P<amud>[.:]|ע\"א|ע\"ב|עמוד [אב])?$")
RE_MISH = re.compile(rf"^(?P<dir>לקמן|לעיל|כדלקמן|כדלעיל)?\s*(?:(?:ב?מסכת)\s+)?(?P<tr>[^()]*?)\s*(?:ב?פ\"|ב?פרק\s+)(?P<ch>[א-ת]{{1,3}})\"?\s*(?:מ\"|משנה\s+)(?P<m>[א-ת\"]{{1,4}})$")

def valid_num(s):
    letters = re.sub(r"[^\u05d0-\u05ea]", "", s)
    if letters in ("שם", "רבה") or len(letters) > 3: return False
    v = heb_num(s)
    return v is not None and v > 0

def canon(s):
    letters = re.sub(r"[^\u05d0-\u05ea]", "", s or "").translate(FINAL)
    return letters == heb_canon(heb_num(letters) or 0)

def parse_paren(inner):
    """('verse'|'chapter'|'talmud'|'mishnah'|None, fields)"""
    s = inner.strip().replace("״", '"').replace("׳", "'")
    s = re.sub(r"\s+(ושם|וש\"נ|ע\"ש|ושם נסמן|וע\"ש)$", "", s)
    if re.match(r'^שם\s+(ע"[אב]|מ"|פ"|עמוד|דף)', s): return None, {}
    m = RE_VERSE.match(s)
    if m:
        bk = m.group("book").strip()
        if bk == "שם": return "verse", {"ibid": True, "ch": heb_num(m.group("ch")), "v": heb_num(m.group("v")), "chh": m.group("ch"), "vh": m.group("v")}
        known, book = book_of(bk)
        if known and valid_num(m.group("ch")) and valid_num(m.group("v")):
            return "verse", {"bookh": bk, "book": book, "ch": heb_num(m.group("ch")), "v": heb_num(m.group("v")), "chh": m.group("ch"), "vh": m.group("v")}
    m = RE_MISH.match(s)
    if m:
        tr = m.group("tr").strip()
        if tr == "ב": tr = ""
        if tr.startswith(("תוספתא", "ירושלמי", "תוספ", "ספרי", "ספרא", "מכילתא")): return None, {}
        chl = re.sub(r"[^\u05d0-\u05ea]", "", m.group("ch")).translate(FINAL); ml = re.sub(r"[^\u05d0-\u05ea]", "", m.group("m")).translate(FINAL)
        if not (heb_num(chl) and heb_num(ml)): return None, {}
        okn = chl == heb_canon(heb_num(chl)) and ml == heb_canon(heb_num(ml))
        return "mishnah", {"dir": m.group("dir"), "tr": tr, "ch": heb_num(chl), "m": heb_num(ml), "numeral_ok": okn}
    has_daf = ("דף" in s or "ד'" in s or re.search(r"[.:]$", s))
    m = RE_DAF.match(s)
    if m and (has_daf or BAVLI_HE.exact(m.group("tr").strip())):
        tr = m.group("tr").strip()
        if tr.startswith("ב") and tr[1:] in BAVLI_HE and tr not in BAVLI_HE: tr = tr[1:]
        if m.group("daf").startswith('פ"'): return None, {}
        if tr == "" or tr == "שם" or tr in BAVLI_HE:
            amud = m.group("amud")
            a = None if not amud else ("a" if amud in (".", "ע\"א", "עמוד א") else "b")
            dv = heb_num(m.group("daf"))
            if m.group("daf") not in ("שם", "שם.") and dv and 2 <= dv <= 180 and not tr.startswith(("ירושלמי", "תוספתא", "תוספ")):
                return "talmud", {"dir": m.group("dir"), "tr": tr, "daf": heb_num(m.group("daf")), "amud": a, "dafh": m.group("daf")}
    m = RE_CHAP.match(s)
    if m:
        bk = m.group("book").strip()
        if bk == "שם" and valid_num(m.group("ch")): return "chapter", {"ibid": True, "ch": heb_num(m.group("ch")), "chh": m.group("ch")}
        known, book = book_of(bk)
        if known and valid_num(m.group("ch")): return "chapter", {"bookh": bk, "book": book, "ch": heb_num(m.group("ch")), "chh": m.group("ch")}
    if s == "שם": return "ibid", {}
    return None, {}

# ---------------------------------------------------------------- prose references
PROSE = ["דכתיב", "כתיב", "וכתיב", "הכתיב", "והכתיב", "מדכתיב", "כדכתיב", "דכתיבא", "שנאמר", "ונאמר",
         "ואומר", "אמר קרא", "דאמר קרא", "ואמר קרא", "תלמוד לומר", "ת\"ל", "שנא'", "כמה דאת אמר", "כמד\"א",
         "מה טעם", "מה טעמא"]
LEAD = {"הכא", "התם", "ביה", "בתריה", "בה", "בהו", "נמי", "גבי"}

def prose_refs(text):
    toks = text.split()
    i = 0
    while i < len(toks):
        hit = None
        for f in PROSE:
            fw = f.split()
            if [clean(t) for t in toks[i:i + len(fw)]] == [clean(x) for x in fw]:
                hit = f; break
        if not hit: i += 1; continue
        rest = toks[i + len(hit.split()):]
        while rest and clean(rest[0]) in LEAD: rest = rest[1:]
        i += len(hit.split())
        if any("(" in t for t in rest[:2]): continue
        words = quote_tokens(rest)
        if len(words) < 2: continue
        hits = IX.search(n1(words), need=2)
        if hits and hits[0][0] >= 2:
            k, ref = hits[0]
            yield {"kind": "prose", "formula": hit, "status": "ok", "ref": list(ref), "k": k, "words": words[:k]}
        else:
            yield {"kind": "prose", "formula": hit, "status": "unchecked", "words": words[:6]}

# ---------------------------------------------------------------- page-quote check (mechanical)
TRIG = {}
def page_trigrams(tr, i):
    key = (tr, i)
    if key not in TRIG:
        txt = BAVLI_PAGES[tr]
        s = set()
        if 0 <= i < len(txt) and txt[i]:
            for seg in txt[i]:
                w = [norm1(x) for x in plain(seg).split()]
                w = [x for x in w if x]
                s |= {tuple(w[j:j + 3]) for j in range(len(w) - 2)}
        TRIG[key] = s
    return TRIG[key]

def quote_on_page(tr, idx, before, after):
    grams = set()
    for q in (before[-6:], after[:6]):
        w = [x for x in (norm1(t) for t in q) if x]
        grams |= {tuple(w[j:j + 3]) for j in range(len(w) - 2)}
    if not grams: return None
    pages = set()
    for d in (-1, 0, 1): pages |= page_trigrams(tr, idx + d)
    return bool(grams & pages)

# ---------------------------------------------------------------- scanning a document
def scan(corpus, tractate, units, cur_bavli=None):
    """units: [(loc, text, amud_index_or_None)] in reading order."""
    last_book = None; last_ref = None; last_tr = None
    for loc, raw, amud_i in units:
        text = plain(raw)
        n = 0
        last_kind_in_unit = None
        for m in re.finditer(r"\(([^()]{1,45})\)", text):
            kind, f = parse_paren(m.group(1))
            if kind is None: continue
            n += 1
            before = before_tokens(text[:m.start()].split()[-10:])
            after = quote_tokens(text[m.end():].split()[:12])
            r = {"corpus": corpus, "tractate": tractate, "loc": loc, "n": n, "kind": kind, "raw": m.group(0)}
            prev_kind = last_kind_in_unit
            last_kind_in_unit = "verse" if kind in ("verse", "chapter", "ibid") else kind
            if f.get("ibid") and prev_kind != "verse": continue
            if kind == "ibid":
                if not last_ref or last_kind_in_unit != "verse": continue
                kind = r["kind"] = "verse" if last_ref[2] else "chapter"
                f = {"book": last_ref[0], "ch": last_ref[1], "v": last_ref[2], "ibid": True}
            if kind in ("verse", "chapter"):
                if f.get("ibid"):
                    if not last_book: continue
                    f["book"] = last_book
                    f["bookh"] = "שם"
                r.update(book=f["book"], bookh=f.get("bookh"), ch=f["ch"], v=f.get("v"), chh=f.get("chh"), vh=f.get("vh"), ibid=bool(f.get("ibid")))
                if f["book"] is None:
                    r["status"] = "outside-tanakh"; yield r; continue
                last_book = f["book"]
                last_ref = (f["book"], f["ch"], f.get("v"))
                if kind == "verse":
                    r.update(classify_verse(f["book"], f["ch"], f["v"], before, after))
                else:
                    r.update(classify_chapter(f["book"], f["ch"], before, after))
                if r["status"] in ("no-such-chapter", "no-such-verse") and not (canon(f.get("chh")) and (kind == "chapter" or canon(f.get("vh")))):
                    r["status"] = "malformed-numeral"
                if r["status"] == "miss":
                    triage_miss(r, before, after, f["book"], f["ch"], f.get("v"))
                if r["status"] != "ok":
                    r["before"] = before[-6:]; r["after"] = after[:6]
                for key in ("chh", "vh"):
                    if r.get(key):
                        letters = re.sub(r"[^א-ת]", "", r[key]).translate(FINAL)
                        r[key + "_ok"] = letters == heb_canon(heb_num(r[key]) or 0)
                yield r
            elif kind == "talmud":
                tr = f["tr"]
                if tr in ("", "שם"):
                    near = named_before(text[:m.start()].split(), BAVLI_HE, chapters=True)
                    cands = near + [x for x in ((last_tr, cur_bavli) if tr == "שם" else (cur_bavli, last_tr)) if x and x not in near]
                    good = [x for x in cands if page_exists(x, f["daf"], f["amud"])]
                    target = good[0] if good else (cands[0] if cands else None)
                    r["candidates"] = cands
                    if near and target in near: r["inferred"] = True
                else: target = BAVLI_HE.get(tr)
                if tr not in ("", "שם"): last_tr = target
                r.update(dir=f["dir"], target=target, daf=f["daf"], amud=f["amud"], dafh=f["dafh"], trh=tr)
                letters = re.sub(r"[^\u05d0-\u05ea]", "", f["dafh"]).translate(FINAL)
                r["numeral_ok"] = letters == heb_canon(f["daf"])
                if target is None:
                    r["status"] = "no-tractate"; yield r; continue
                lo, hi = BAVLI_RANGE[target]
                idxs = [2 * (f["daf"] - 1) + (0 if f["amud"] in (None, "a") else 1)]
                if f["amud"] is None: idxs.append(idxs[0] + 1)
                if not any(lo <= i <= hi for i in idxs):
                    r["status"] = "no-such-page"; r["range"] = [amud_name(lo), amud_name(hi)]
                    if not r["numeral_ok"]: r["status"] = "malformed-numeral"
                else:
                    r["status"] = "ok"
                    if f["dir"] and target == cur_bavli and amud_i is not None:
                        top = idxs[-1]          # the later amud when only the daf is given
                        if "לקמן" in f["dir"] and top < amud_i: r["status"] = "wrong-direction"
                        if "לעיל" in f["dir"] and idxs[0] > amud_i: r["status"] = "wrong-direction"
                    if r["status"] == "ok":
                        q = quote_on_page(target, idxs[0], before, after)
                        r["quote_on_page"] = q
                r["before"] = before[-6:]; r["after"] = after[:6]
                yield r
            elif kind == "mishnah":
                tr = f["tr"]
                if tr in ("", "שם"):
                    near = named_before(text[:m.start()].split(), MISH_HE)
                    cur = cur_mishnah(tractate, corpus)
                    cands = near + ([cur] if cur and cur not in near else [])
                    def ok(t): return 1 <= f["ch"] <= len(MISH_SHAPE[t]) and 1 <= f["m"] <= MISH_SHAPE[t][f["ch"] - 1]
                    good = [x for x in cands if ok(x)]
                    target = good[0] if good else (cands[0] if cands else None)
                    r["candidates"] = cands
                else: target = next((MISH_HE.get(v) for v in variants(tr) if MISH_HE.get(v)), None)
                r.update(dir=f["dir"], target=target, ch=f["ch"], m=f["m"], trh=tr, numeral_ok=f.get("numeral_ok", True))
                if target is None: r["status"] = "no-tractate"
                else:
                    shape = MISH_SHAPE[target]
                    if not (1 <= f["ch"] <= len(shape)): r["status"] = "no-such-chapter"
                    elif not (1 <= f["m"] <= shape[f["ch"] - 1]): r["status"] = "no-such-mishnah"; r["chlen"] = shape[f["ch"] - 1]
                    else: r["status"] = "ok"
                    if r["status"] != "ok" and not r["numeral_ok"]: r["status"] = "malformed-numeral"
                yield r
        if corpus in ("bavli", "yer", "mishnah"):
            for p in prose_refs(text):
                p.update(corpus=corpus, tractate=tractate, loc=loc)
                yield p

PFX = "בדולמשכה"
def variants(w):
    out = [w]
    if len(w) > 3 and w[0] in PFX: out.append(w[1:])
    if len(w) > 4 and w[0] in PFX and w[1] in PFX: out.append(w[2:])
    return out

def named_before(words, table, chapters=False):
    """Tractates named in the last words before a reference, nearest first: by name
    ("בשבת", "דזבחים", "במסכת יבמות") or, for the Bavli, by chapter name ("בהעור והרוטב")."""
    ws = [clean(w).replace("״", '"').replace("׳", "'") for w in words[-10:]]
    found = []
    for j in range(len(ws) - 1, -1, -1):
        for span in (2, 1):
            if j - span + 1 < 0: continue
            first, rest = ws[j - span + 1], ws[j - span + 2:j + 1]
            for v in variants(first):
                hit = table.get(" ".join([v] + rest))
                if hit and len(v) >= 3 and hit not in found: found.append(hit)
        if chapters:
            for cws, t in CHAPTERS:
                k = len(cws)
                if j - k + 1 < 0: continue
                seg = [tnorm(x) for x in ws[j - k + 1:j + 1]]
                if any(tnorm(v) == cws[0] for v in variants(ws[j - k + 1])) and seg[1:] == cws[1:] and t not in found:
                    found.append(t)
    return found

def page_exists(t, daf, amud):
    lo, hi = BAVLI_RANGE[t]
    i = 2 * (daf - 1) + (0 if amud in (None, "a") else 1)
    return any(lo <= x <= hi for x in ([i, i + 1] if amud is None else [i]))

def cur_mishnah(tractate, corpus):
    if tractate.startswith("Mishnah ") or tractate == "Pirkei Avot": return tractate
    t = tractate.replace("Jerusalem Talmud ", "")
    for c in ("Mishnah " + t, "Mishnah " + t.replace("Taanit", "Ta'anit")):
        if c in MISH_SHAPE: return c
    return None

def units_for(kind, title):
    txt = text_of(kind, title)
    if txt is None: return []
    out = []
    for path, s in flat(txt):
        if kind in ("bavli", "rashi", "tosafot"):
            loc = amud_name(path[0]) + ":" + ":".join(str(p + 1) for p in path[1:])
            out.append((loc, s, path[0]))
        else:
            out.append((":".join(str(p + 1) for p in path), s, None))
    return out

def main():
    w = open(OUT, "w", encoding="utf-8")
    c = collections.Counter()
    jobs = [("mishnah", t, t, None) for t in T["mish"]]
    jobs += [("bavli", t, t, t) for t in T["bavli"]]
    jobs += [("rashi", t, t, t) for t in T["bavli"]]
    jobs += [("tosafot", t, t, t) for t in T["bavli"]]
    jobs += [("bartenura", t, t, None) for t in T["mish"]]
    jobs += [("yer", t, t, None) for t in T["yer"]]
    for corpus, title, tractate, cur in jobs:
        for r in scan(corpus, tractate, units_for(corpus, title), cur):
            w.write(json.dumps(r, ensure_ascii=False) + "\n")
            c[(corpus, r["kind"], r["status"])] += 1
        print(corpus, title, flush=True, file=sys.stderr)
    for k in sorted(c): print(*k, c[k])

if __name__ == "__main__":
    main()
