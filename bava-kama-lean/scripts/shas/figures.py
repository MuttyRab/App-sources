"""Numbers in a short phrase, as values: written out ("שמונה עשרה" = 18, "ארבע מאות" = 400) or
abbreviated ("י"ח" = 18, "ת'" = 400). Used to keep only differences where the value differs."""
import re, sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
import refs
UNITS = {"אחד": 1, "אחת": 1, "שנים": 2, "שתים": 2, "שני": 2, "שתי": 2, "שלשה": 3, "שלש": 3, "שלשת": 3,
         "ארבעה": 4, "ארבע": 4, "ארבעת": 4, "חמשה": 5, "חמש": 5, "חמשת": 5, "ששה": 6, "שש": 6, "ששת": 6,
         "שבעה": 7, "שבע": 7, "שבעת": 7, "שמונה": 8, "שמנה": 8, "שמונת": 8, "תשעה": 9, "תשע": 9, "תשעת": 9}
TENS = {"עשרה": 10, "עשר": 10, "עשרת": 10, "עשרים": 20, "שלשים": 30, "ארבעים": 40, "חמשים": 50,
        "ששים": 60, "שבעים": 70, "שמונים": 80, "תשעים": 90}
BIG = {"מאה": 100, "מאתים": 200, "אלף": 1000, "אלפים": 2000}
def bare(w):
    c = re.sub(r"['\"״׳]", "", refs.clean(w))
    return c
def word_value(w):
    c = refs.clean(w).replace("״", '"').replace("׳", "'")
    if re.fullmatch(r"[ובלמש]?[א-ת]{1,3}\"[א-ת]|[ובלמש]?[א-ת]'", c):
        letters = re.sub(r"['\"]", "", c)
        if letters in ("ה",): return None          # ה' is the Name
        for cand in (letters, letters[1:] if letters[0] in "ובלמש" and len(letters) > 1 else None):
            if cand:
                v = refs.heb_num(cand)
                if v and refs.heb_canon(v) == cand.translate(refs.FINAL): return ("n", v)
        return None
    b = bare(w)
    for v in (b, b[1:] if len(b) > 2 and b[0] in "ובלמשה" else None):
        if not v: continue
        if v in UNITS: return ("u", UNITS[v])
        if v in TENS: return ("t", TENS[v])
        if v in BIG: return ("b", BIG[v])
        if v in ("מאות",): return ("x", 100)
    return None
def values(words):
    """The numbers a phrase states, compounds combined."""
    out, cur = [], None
    for w in words:
        wv = word_value(w)
        if wv is None:
            if cur is not None: out.append(cur); cur = None
            continue
        kind, v = wv
        if kind == "x" and cur is not None: cur *= 100; continue
        if cur is None: cur = v
        elif kind in ("t", "u", "n") and v < cur: cur += v      # עשרים וחמש
        elif kind == "t" and v == 10 and cur < 10: cur += 10     # שמונה עשרה
        else: out.append(cur); cur = v
    if cur is not None: out.append(cur)
    return out
def dr_swap(a, b):
    """Two words that differ only by ד/ר (a classic copying confusion)."""
    if len(a) != len(b) or a == b: return False
    diff = [(x, y) for x, y in zip(a, b) if x != y]
    return len(diff) == 1 and set(diff[0]) == {"ד", "ר"}
