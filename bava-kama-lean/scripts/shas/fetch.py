"""Download every tractate of Mishnah, Bavli, Yerushalmi, and Rashi / Tosafot / Bartenura from Sefaria."""
import json, os, sys, time, urllib.request, urllib.parse
OUT = sys.argv[1]
T = json.load(open(sys.argv[2]))
API = "https://www.sefaria.org/api/v3/texts/"
JOBS = []
for t in T["bavli"]:
    JOBS += [("bavli", t, t, "hebrew|Wikisource Talmud Bavli"),
             ("rashi", t, f"Rashi on {t}", "hebrew"), ("tosafot", t, f"Tosafot on {t}", "hebrew")]
for t in T["yer"]:
    JOBS.append(("yer", t, t, "hebrew|The Jerusalem Talmud, edition by Heinrich W. Guggenheimer. Berlin, De Gruyter, 1999-2015"))
for t in T["mish"]:
    JOBS += [("mishnah", t, t, "hebrew|Mishnah, ed. Romm, Vilna 1913"), ("bartenura", t, f"Bartenura on {t}", "hebrew")]
for kind, key, title, ver in JOBS:
    os.makedirs(f"{OUT}/{kind}", exist_ok=True)
    f = f"{OUT}/{kind}/{key}.json"
    if os.path.exists(f) and os.path.getsize(f) > 200: continue
    url = API + urllib.parse.quote(title.replace(" ", "_")) + "?version=" + urllib.parse.quote(ver)
    for attempt in range(5):
        try:
            with urllib.request.urlopen(url, timeout=120) as r: data = r.read()
            j = json.loads(data)
            if not j.get("versions"): print("NOVERSION", kind, title); break
            open(f, "wb").write(data); break
        except Exception as e:
            print("retry", kind, title, e); time.sleep(3 * (attempt + 1))
    time.sleep(0.3)
print("done")
