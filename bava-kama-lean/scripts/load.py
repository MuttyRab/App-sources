import json, glob, re, os
BASE = os.environ.get("BKDATA", "data")

def amud_key(p):
    return (int(p[:-1]), p[-1])

def bavli():
    """[(amud, seg_no, text)] in order, Wikisource Talmud Bavli (CC-BY-SA)."""
    out = []
    files = glob.glob(f"{BASE}/ws/*.json")
    for f in sorted(files, key=lambda f: amud_key(os.path.basename(f)[:-5])):
        p = os.path.basename(f)[:-5]
        j = json.load(open(f, encoding="utf-8"))
        t = [x for x in j["versions"] if x["versionTitle"] == "Wikisource Talmud Bavli"][0]["text"]
        for i, s in enumerate(t, 1):
            out.append((p, i, s))
    return out

BOOKS = ["Genesis","Exodus","Leviticus","Numbers","Deuteronomy","Joshua","Judges","I_Samuel","II_Samuel","I_Kings","II_Kings","Isaiah","Jeremiah","Ezekiel","Hosea","Joel","Amos","Obadiah","Jonah","Micah","Nahum","Habakkuk","Zephaniah","Haggai","Zechariah","Malachi","Psalms","Proverbs","Job","Song_of_Songs","Ruth","Lamentations","Ecclesiastes","Esther","Daniel","Ezra","Nehemiah","I_Chronicles","II_Chronicles"]

HEB = {"בראשית":"Genesis","שמות":"Exodus","ויקרא":"Leviticus","במדבר":"Numbers","דברים":"Deuteronomy","יהושע":"Joshua","שופטים":"Judges","שמואל א":"I_Samuel","שמואל ב":"II_Samuel","מלכים א":"I_Kings","מלכים ב":"II_Kings","ישעיהו":"Isaiah","ישעיה":"Isaiah","ירמיהו":"Jeremiah","ירמיה":"Jeremiah","יחזקאל":"Ezekiel","הושע":"Hosea","יואל":"Joel","עמוס":"Amos","עובדיה":"Obadiah","יונה":"Jonah","מיכה":"Micah","נחום":"Nahum","חבקוק":"Habakkuk","צפניה":"Zephaniah","חגי":"Haggai","זכריה":"Zechariah","מלאכי":"Malachi","תהלים":"Psalms","משלי":"Proverbs","איוב":"Job","שיר השירים":"Song_of_Songs","רות":"Ruth","איכה":"Lamentations","קהלת":"Ecclesiastes","אסתר":"Esther","דניאל":"Daniel","עזרא":"Ezra","נחמיה":"Nehemiah","דברי הימים א":"I_Chronicles","דברי הימים ב":"II_Chronicles"}

def tanakh_raw():
    t = {}
    for b in BOOKS:
        j = json.load(open(f"{BASE}/tanakh/{b}.json", encoding="utf-8"))
        v = [x for x in j["versions"] if x["versionTitle"] == "Tanach with Text Only"][0]["text"]
        t[b] = v
    return t
