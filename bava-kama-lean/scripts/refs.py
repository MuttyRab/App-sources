"""Find every verse reference in Bavli Bava Kamma and check it against the Tanakh.

Two kinds of reference, as Lexifina had structured and prose references:
  cite  - an explicit "(book ch, v)" citation printed in the Wikisource edition
  prose - words the Gemara introduces as Scripture ("דכתיב", "שנאמר", "ת"ל", ...)
Output: refs.json with one record per reference.
"""
import sys, json, re, collections
import os; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import load

FINAL = str.maketrans("ךםןףץ", "כמנפצ")
def clean(w):
    w = re.sub(r"<[^>]+>", "", w)
    w = w.replace("‍", "")
    w = re.sub(r"[^א-ת'\"״׳]", "", w)
    return w
def norm0(w):
    """exact level: letters only, final forms folded, Divine Name expanded"""
    w = clean(w).replace("״", '"').replace("׳", "'")
    m = re.fullmatch(r"([ובלכמשד]{0,2})ה'", w)
    if m or w == "יי":  # abbreviated Name, possibly with prefixes (וה', לה')
        return (m.group(1) if m else "") + "יהוה"
    w = re.sub(r"['\"]", "", w)
    w = w.translate(FINAL)
    if w == "אלקימ": w = "אלהימ"
    if w == "אלקינו": w = "אלהינו"
    if w == "אלקיכמ": w = "אלהיכמ"
    if w == "אלקיכ": w = "אלהיכ"
    if w == "אלקי": w = "אלהי"
    return w
def norm1(w):
    """spelling level: matres lectionis ו and י dropped (plene/defective)"""
    return norm0(w).replace("ו", "").replace("י", "")

GEMATRIA = dict(zip("אבגדהוזחטיכלמנסעפצקרשת",
                    [1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400]))
def heb_num(s):
    s = re.sub(r"[^א-ת]", "", s).translate(FINAL)
    if not s: return None
    try: return sum(GEMATRIA[c] for c in s)
    except KeyError: return None

def tanakh():
    raw = load.tanakh_raw()
    verses = {}   # (book, ch, v) -> {"k": tokens (ketiv), "q": tokens (qeri), "text": str}
    counts = {}
    raw = {b: [list(c) for c in chs] for b, chs in raw.items()}
    # Sefaria's "Text Only" prints the four short commandments as one verse (Exod 20:13,
    # Deut 5:17); standard Bibles number them as four, and the Talmud's editors cite by
    # the standard numbering. Split them so the table matches.
    for b, c, v, sep in (("Exodus", 20, 13, " לא "), ("Deuteronomy", 5, 17, " ולא ")):
        text = raw[b][c - 1][v - 1]
        parts = text.split(sep)
        if len(parts) == 4:
            parts = [parts[0]] + [sep.strip() + " " + x for x in parts[1:]]
            raw[b][c - 1][v - 1:v] = parts
    for b, chs in raw.items():
        counts[b] = [len(c) for c in chs]
        for ci, c in enumerate(chs, 1):
            for vi, v in enumerate(c, 1):
                v = re.sub(r"<[^>]+>", " ", v).replace("־", " ").replace("׀", " ")
                # ketiv [qeri]
                kt = re.sub(r"\[[^\]]*\]", " ", v)
                qr = re.sub(r"(\S+)\s*\[([^\]]*)\]", r"\2", v)
                verses[(b, ci, vi)] = {"k": [norm0(w) for w in kt.split() if norm0(w)],
                                       "q": [norm0(w) for w in qr.split() if norm0(w)],
                                       "text": qr.strip()}
    return verses, counts

STOP = re.compile(r"^(וגו|כו|וכו|וגומר)$")
def quote_tokens(words):
    """Words that may belong to a quotation, up to the first sign that it ended."""
    out = []
    for w in words:
        c = clean(w).replace("״", '"').replace("׳", "'")
        if not c: continue
        if STOP.match(re.sub(r"['\"]", "", c)): break
        if '"' in c: break                      # Aramaic abbreviation (ת"ל, א"ר ...)
        if c.endswith("'") and not re.fullmatch(r"[ובלכמשד]{0,2}ה'", c): break  # abbreviation (וגו', שנא', ר')
        out.append(c)
        if len(out) >= 14: break
    return out

PFX = set("בלכמשהד")
def fw(a, b):
    """first quoted word a against verse word b (both norm1): equal, or one prefix
    letter more on either side, or a final ה more on either side"""
    return (a == b or (len(b) > 1 and b[0] in PFX and b[1:] == a)
            or (len(a) > 1 and a[0] in PFX and a[1:] == b)
            or b == a + "ה" or a == b + "ה")

def run_at(q, vt, i):
    if i >= len(vt) or not q or not fw(q[0], vt[i]): return 0
    k = 1
    while k < len(q) and i + k < len(vt) and vt[i + k] == q[k]: k += 1
    return k

def best_run(q, vt):
    best, at = 0, -1
    for i in range(len(vt)):
        k = run_at(q, vt, i)
        if k > best: best, at = k, i
    return best, at

def lcs(a, b):
    m = [[0] * (len(b) + 1) for _ in range(len(a) + 1)]
    for i in range(len(a)):
        for j in range(len(b)):
            m[i+1][j+1] = m[i][j] + 1 if a[i] == b[j] else max(m[i][j+1], m[i+1][j])
    return m[-1][-1]

def n1list(t): return [x.replace("ו", "").replace("י", "") for x in t]

class Index:
    def __init__(self, verses):
        self.verses = verses
        self.by1 = collections.defaultdict(set)
        self.t1 = {}
        for ref, v in verses.items():
            self.t1[ref] = (n1list(v["k"]), n1list(v["q"]))
            for form in self.t1[ref]:
                for w in form: self.by1[w].add(ref)
    def match(self, ref, q1):
        """(k, form, at): longest run of the quote inside one verse (ketiv or qeri)."""
        best = (0, "q", -1)
        for form, vt in zip("kq", self.t1[ref]):
            k, at = best_run(q1, vt)
            if k > best[0] or (k == best[0] and form == "q" and k > 0): best = (k, form, at)
        return best
    def overlap(self, ref, q1):
        return max(lcs(q1[:6], vt) for vt in self.t1[ref])
    def search(self, q1, need=2):
        need = min(need, len(q1))
        if need == 0: return []
        if len(q1) >= 2:
            cands = set(self.by1.get(q1[1], set()))
        else:
            cands = set()
            for w, refs in self.by1.items():
                if fw(q1[0], w): cands |= refs
        res = []
        for ref in cands:
            k, form, at = self.match(ref, q1)
            if k >= need: res.append((k, ref))
        res.sort(key=lambda r: (-r[0], load.BOOKS.index(r[1][0]), r[1][1], r[1][2]))
        return res
    def near(self, q1, limit=3):
        """verses sharing most of the quote's first words, in order (for misquotes)"""
        cands = collections.Counter()
        for w in set(q1[:6]):
            for ref in self.by1.get(w, ()): cands[ref] += 1
        top = [r for r, c in cands.items() if c >= 2]
        sc = sorted(((self.overlap(r, q1), r) for r in top), key=lambda x: (-x[0], load.BOOKS.index(x[1][0]), x[1][1], x[1][2]))
        return [(o, r) for o, r in sc[:limit] if o >= 2]

ONES = "אבגדהוזחט"; TENS = "יכלמנסעפצ"; HUND = "קרשת"
def heb_canon(n):
    s = ""
    while n >= 400: s += "ת"; n -= 400
    if n >= 100: s += HUND[n // 100 - 1]; n %= 100
    if n in (15, 16): return s + ("טו" if n == 15 else "טז")
    if n >= 10: s += TENS[n // 10 - 1]; n %= 10
    if n: s += ONES[n - 1]
    return s

LEAD = {"הכא", "התם", "ביה", "בתריה", "בה", "בהו", "נמי", "גבי"}
PROSE = ["דכתיב","כתיב","וכתיב","הכתיב","והכתיב","מדכתיב","כדכתיב","דכתיבא","וכתיבא","שנאמר","ונאמר","ואומר","אמר קרא","דאמר קרא","ואמר קרא","תלמוד לומר"]
PROSE_ABBR = ["ת\"ל","א\"ק","שנא'"]

CITE = re.compile(r"\(([^()]*?)\s+([א-ת\"'׳״]+)\s*,\s*([א-ת\"'׳״]+)\s*\)")

def classify_cite(ix, ref, q1, counts):
    book, ch, vs = ref
    if book is None: return {"status": "unknown-book"}
    if not (1 <= ch <= len(counts[book]) and 1 <= vs <= counts[book][ch - 1]):
        return {"status": "no-such-verse"}
    if not q1: return {"status": "no-quote"}
    k, form, at = ix.match(ref, q1)
    if k >= 2: return {"status": "ok", "k": k, "form": form, "at": at}
    if k == 1:
        o = ix.overlap(ref, q1)
        # a one-word quote followed by the Gemara's own words is normal; a quote that
        # shares 3+ of its first words with the verse but breaks after one is a variant
        return {"status": "variant" if o >= 3 else "ok1", "k": 1, "form": form, "at": at, "overlap": o}
    o = ix.overlap(ref, q1)
    return {"status": "variant" if o >= 2 else "miss", "overlap": o}

def main(out):
    verses, counts = tanakh()
    ix = Index(verses)
    segs = load.bavli()
    recs = []
    for si, (amud, n, text) in enumerate(segs):
        nxt = segs[si + 1][2] if si + 1 < len(segs) else ""
        for m in CITE.finditer(text):
            bookh, chs, vss = m.group(1).strip(), m.group(2), m.group(3)
            ch, vs = heb_num(chs), heb_num(vss)
            book = load.HEB.get(bookh)
            after = text[m.end():]
            words = quote_tokens(after.split())
            if not words and not after.strip(): words = quote_tokens(nxt.split())
            q1 = [norm1(w) for w in words]
            r = {"kind": "cite", "amud": amud, "seg": n, "raw": m.group(0), "book": book,
                 "bookh": bookh, "ch": ch, "v": vs, "chh": chs, "vh": vss, "quote": words}
            canon = all(re.sub(r"[^\u05d0-\u05ea]", "", x).translate(FINAL) == heb_canon(heb_num(x) or 0)
                        for x in (chs, vss))
            r["numeral_ok"] = canon
            r.update(classify_cite(ix, (book, ch, vs), q1, counts))
            if r["status"] not in ("ok", "ok1"):
                r["elsewhere"] = [[list(ref), k] for k, ref in ix.search(q1)[:4]]
                r["near"] = [[list(ref), o] for o, ref in ix.near(q1)]
            recs.append(r)
        toks = text.split()
        for i in range(len(toks)):
            for f in PROSE + PROSE_ABBR:
                fwds = f.split()
                if [clean(t) for t in toks[i:i + len(fwds)]] != [clean(x) for x in fwds]: continue
                rest = toks[i + len(fwds):]
                while rest and clean(rest[0]) in LEAD: rest = rest[1:]
                if any(t.startswith("(") for t in rest[:2]): break    # an explicit citation follows
                words = quote_tokens(rest)
                if not words: break
                q1 = [norm1(w) for w in words]
                hits = ix.search(q1, need=min(2, len(q1)))
                r = {"kind": "prose", "amud": amud, "seg": n, "formula": f, "quote": words, "pos": i}
                if hits and hits[0][0] >= 2:
                    k, ref = hits[0]
                    at = ix.match(ref, q1)
                    r.update(status="ok", ref=list(ref), k=k, form=at[1], at=at[2], nverses=len(hits))
                else:
                    # the formula words are also plain Aramaic ("כתיב ביה", "ואומר"):
                    # without a 2-word match nothing is claimed either way
                    r.update(status="unchecked")
                recs.append(r)
                break
    json.dump(recs, open(out, "w", encoding="utf-8"), ensure_ascii=False, indent=0)
    c = collections.Counter((r["kind"], r["status"]) for r in recs)
    for k, v in sorted(c.items()): print(k, v)
    print("non-canonical numerals:", [(r["amud"], r["seg"], r["raw"]) for r in recs if r["kind"] == "cite" and not r["numeral_ok"]])
    json.dump({"counts": counts, "verses": {f"{b}|{c}|{v}": x for (b, c, v), x in verses.items()}},
              open(out.replace(".json", "_tanakh.json"), "w", encoding="utf-8"), ensure_ascii=False)

if __name__ == "__main__":
    main(sys.argv[1])
