"""Count claims in the Mishnah: "N things ... ואלו הן: a. b. c." Does the list have N items?"""
import json, re, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import figures as F
DATA = sys.argv[1]
T = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "tractates.json")))
out = []
for mt in T["mish"]:
    txt = json.load(open(f"{DATA}/mishnah/{mt}.json", encoding="utf-8"))["versions"][0]["text"]
    for c, ch in enumerate(txt, 1):
        for m, s in enumerate(ch, 1):
            s = re.sub(r"<[^>]+>", "", s)
            for hit in re.finditer(r"(ואלו הן|ואלו הם|ואילו הן|אלו הן)", s):
                head = s[max(0, hit.start() - 90):hit.start()]
                sent = re.split(r"[.:]", head)[-1] if "." in head or ":" in head else head
                nums = F.values(sent.split())
                if not nums: continue
                n = nums[0]
                tail = s[hit.end():]
                body = re.split(r":", tail)[0]
                items = [x.strip() for x in re.split(r"[.,;]", body) if re.sub(r"[^א-ת]", "", x)]
                out.append({"where": f"{mt} {c}:{m}", "claim": n, "items": len(items), "head": sent.strip()[-50:], "list": items[:20]})
ok = [x for x in out if x["claim"] == x["items"]]
bad = [x for x in out if x["claim"] != x["items"]]
print("claims", len(out), "match", len(ok), "differ", len(bad))
for x in bad: print(x["where"], "| says", x["claim"], "| lists", x["items"], "|", x["head"], "|", " / ".join(x["list"])[:220])
json.dump(out, open(sys.argv[2], "w", encoding="utf-8"), ensure_ascii=False)
