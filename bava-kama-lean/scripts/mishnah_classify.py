import sys, os, re, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import refs
o = json.load(open(sys.argv[1], encoding="utf-8"))
PABBR = {"רה\"ר": "רשות הרבים", "רה\"י": "רשות היחיד", "ע\"ג": "על גבי", "אע\"פ": "אף על פי", "ב\"ה": "בית הלל", "ב\"ש": "בית שמאי",
         "מ\"מ": "מכל מקום", "א\"ל": "אמר לו", "א\"ר": "אמר רבי", "ע\"מ": "על מנת", "חש\"ו": "חרש שוטה וקטן",
         "נ\"ש": "נזק שלם", "חכ\"א": "חכמים אומרים", "ר\"י": "רבי יהודה", "ע\"ז": "עבודה זרה", "אח\"כ": "אחר כך",
         "א\"י": "ארץ ישראל", "א\"כ": "אם כן", "וגו'": "וגומר", "ג'": "שלשה", "ד'": "ארבעה", "ה'": "חמשה",
         "ל'": "שלשים", "ט\"ז": "ששה עשר", "ש\"מ": "שמע מינה", "וה\"ה": "והוא הדין", "בד\"א": "במה דברים אמורים", "בעה\"ב": "בעל הבית"}
def expand(ws):
    out = []
    for w in ws:
        c = refs.clean(w).replace("״", '"').replace("׳", "'")
        hit = None
        for a, e in PABBR.items():
            m = re.fullmatch(r"([ובלמהש]{0,2})" + re.escape(a), c)
            if m: hit = (m.group(1) + e).split(); break
        out += hit if hit else [c]
    return [x for x in out if re.sub(r"[^א-ת]", "", x)]
def k1(w): return refs.norm1(w)
NUM = {"ארבע": "ארבעה", "שלש": "שלשה"}
def k2(w):   # fold final mem/nun and final he/aleph; number gender
    w = NUM.get(w, w); w = k1(w); w = re.sub(r"[מנ]$", "נ", w); w = re.sub(r"[הא]$", "ה", w); return w
def k3(w):   # also drop article / conjunction / relative prefixes
    w = k2(w); return re.sub(r"^[השד]", "", w) if len(w) > 2 else w
def cls(x):
    v, b = expand(x["vilna"].split()), expand(x["bavli"].split())
    if [k1(w) for w in v] == [k1(w) for w in b]: return "abbreviation"
    if [k2(w) for w in v] == [k2(w) for w in b]: return "ending (ים/ין, ה/א)"
    if [k3(w) for w in v] == [k3(w) for w in b]: return "article/prefix"
    if not v or not b:
        return "omitted/added"
    return "wording"
c = collections.Counter()
for x in o:
    x["class"] = cls(x); c[x["class"]] += 1
print(c)
json.dump(o, open(sys.argv[1], "w", encoding="utf-8"), ensure_ascii=False, indent=0)
for x in o:
    if x["class"] in ("wording", "omitted/added"):
        print(x["class"][:4], x["mishnah"], x["where"], "| V:", x["vilna"], "| B:", x["bavli"])
