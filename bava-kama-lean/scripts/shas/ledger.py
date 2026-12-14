"""Each Talmud's own record of problems, and integrity checks on the source data."""
import json, re, sys, os, collections
DATA = sys.argv[1]
T = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "tractates.json")))
NIK = re.compile(r"[֑-ׇ]")
def flat(t, p=()):
    if isinstance(t, str): yield p, t
    elif isinstance(t, list):
        for i, x in enumerate(t): yield from flat(x, p + (i,))
def load(kind, title):
    f = f"{DATA}/{kind}/{title}.json"
    return json.load(open(f, encoding="utf-8"))["versions"][0]["text"] if os.path.exists(f) else None
BAVLI = {"contradiction raised (ורמינהו, רמי)": r"(^|\s)(ורמינהו|רמי|ורמי|רמא)(\s|$)",
         "difficulty (קשיא)": r"(^|\s)(קשיא|וקשיא)(\s|$)",
         "  of which answered 'no difficulty' (לא קשיא)": r"לא קשיא",
         "refutation (תיובתא)": r"(^|\s)תיובתא(\s|$)",
         "question left open (תיקו)": r"(^|\s)תיקו(\s|$)",
         "text emended (אימא, תני, הכי קתני)": r"(^|\s)(אימא|הכי קתני)(\s|$)",
         "text declared corrupt (שבשתא, חסורי מיחסרא)": r"(שבשתא|חסורי מיחסרא)"}
YER = {"difficulty (קשיא, קשייא)": r"(^|\s)(קשיא|קשייא|וקשיא|וקשייא)(\s|$)",
       "challenge (ולא כן, והא תני)": r"(^|\s)(ולא כן|והא תני)(\s|$)",
       "objection unanswered (לא אתיא)": r"לא אתיא",
       "question left open (תיבעי, צריכה)": r"(^|\s)(תיבעי|צריכה|תיבעי לה)(\s|$)",
       "resolution (תיפתר)": r"(^|\s)תיפתר(\s|$)"}
res = {"bavli": collections.Counter(), "yer": collections.Counter()}
integ = collections.Counter(); examples = collections.defaultdict(list)
for kind, tlist, pats in (("bavli", T["bavli"], BAVLI), ("yer", T["yer"], YER)):
    for t in tlist:
        txt = load(kind, t)
        for p, s in flat(txt):
            s2 = NIK.sub("", re.sub(r"<[^>]+>", " ", s))
            for k, pat in pats.items(): res[kind][k] += len(re.findall(pat, s2))
for kind in ("mishnah", "bavli", "yer", "rashi", "tosafot", "bartenura"):
    tl = T["mish"] if kind in ("mishnah", "bartenura") else (T["yer"] if kind == "yer" else T["bavli"])
    for t in tl:
        title = t
        txt = load(kind, title)
        if txt is None: integ[(kind, "missing work")] += 1; examples[(kind, "missing work")].append(t); continue
        seen = collections.Counter()
        for p, s in flat(txt):
            s2 = re.sub(r"<[^>]+>", " ", s)
            if not s2.strip(): continue
            integ[(kind, "segments")] += 1
            if s2.count("(") != s2.count(")"):
                integ[(kind, "unbalanced ( )")] += 1; examples[(kind, "unbalanced ( )")].append(f"{t} {p}")
            if s2.count("[") != s2.count("]"):
                integ[(kind, "unbalanced [ ]")] += 1; examples[(kind, "unbalanced [ ]")].append(f"{t} {p}")
        if kind == "bavli":
            have = [i for i, a in enumerate(txt) if a and any(x.strip() for x in a)]
            gaps = [i for i in range(have[0], have[-1] + 1) if i not in have]
            if gaps: integ[(kind, "amudim with no text inside the range")] += len(gaps); examples[(kind, "amudim with no text inside the range")].append(f"{t}: {[f'{i//2+1}{chr(97+i%2)}' for i in gaps][:8]}")
print(json.dumps({k: dict(v) for k, v in res.items()}, ensure_ascii=False, indent=1))
for k in sorted(integ): print(k, integ[k], examples.get(k, [])[:4])
