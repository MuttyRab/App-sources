#!/usr/bin/env python3
"""Writes the X app's compiled resources without aapt2.

Google's SDK download server is not reachable from the build machine, so this
script encodes the binary AndroidManifest.xml, the binary resource XML files and
resources.arsc directly. Usage: mkres.py OUT_DIR VERSION_CODE VERSION_NAME
"""
import os
import struct
import sys

ANDROID_NS = "http://schemas.android.com/apk/res/android"
PKG = "lite.x.qin"

# Framework attribute ids (android.R.attr, API 34).
A = {
    "theme": 0x1010000, "label": 0x1010001, "icon": 0x1010002, "name": 0x1010003,
    "enabled": 0x101000e, "exported": 0x1010010, "launchMode": 0x101001d,
    "screenOrientation": 0x101001e, "configChanges": 0x101001f,
    "targetPackage": 0x1010021, "value": 0x1010024, "resource": 0x1010025,
    "mimeType": 0x1010026, "scheme": 0x1010027, "host": 0x1010028,
    "pathPrefix": 0x101002b, "action": 0x101002d, "data": 0x101002e,
    "targetClass": 0x101002f, "windowBackground": 0x1010054,
    "height": 0x1010155, "width": 0x1010159, "drawable": 0x1010199,
    "color": 0x10101a5, "alwaysRetainTaskState": 0x1010203,
    "minSdkVersion": 0x101020c, "versionCode": 0x101021b,
    "versionName": 0x101021c, "windowSoftInputMode": 0x101022b,
    "targetSdkVersion": 0x1010270, "allowBackup": 0x1010280,
    "hardwareAccelerated": 0x10102d3, "largeHeap": 0x101035a,
    "supportsRtl": 0x10103af, "viewportWidth": 0x1010402,
    "viewportHeight": 0x1010403, "fillColor": 0x1010404, "pathData": 0x1010405,
    "strokeColor": 0x1010406, "strokeWidth": 0x1010407,
    "strokeLineCap": 0x101040b, "strokeLineJoin": 0x101040c,
    "statusBarColor": 0x1010451, "navigationBarColor": 0x1010452,
    "windowLightStatusBar": 0x10104e0, "usesCleartextTraffic": 0x10104ec,
    "resizeableActivity": 0x10104f6, "shortcutId": 0x1010528,
    "shortcutShortLabel": 0x1010529, "roundIcon": 0x101052c,
    "windowLightNavigationBar": 0x101056c, "compileSdkVersion": 0x1010572,
    "compileSdkVersionCodename": 0x1010573, "foregroundServiceType": 0x1010599,
}
THEME_MATERIAL_NOACTIONBAR = 0x0103022E
THEME_MATERIAL_LIGHT_NOACTIONBAR = 0x01030241

# App resource ids. Keep these stable: Java code refers to some of them.
R = {
    "color/bg": 0x7F010000,
    "drawable/ic_bg": 0x7F020000,
    "drawable/ic_fg": 0x7F020001,
    "mipmap/ic_launcher": 0x7F030000,
    "string/sc_home": 0x7F040000,
    "string/sc_search": 0x7F040001,
    "string/sc_notif": 0x7F040002,
    "string/sc_msgs": 0x7F040003,
    "string/sc_post": 0x7F040004,
    "style/App": 0x7F050000,
    "xml/shortcuts": 0x7F060000,
}

T_REF, T_STR, T_FLOAT, T_DIM, T_DEC, T_HEX, T_BOOL, T_ARGB = 0x01, 0x03, 0x04, 0x05, 0x10, 0x11, 0x12, 0x1C


def ref(name):
    return (T_REF, R[name])


def b(v):
    return (T_BOOL, 0xFFFFFFFF if v else 0)


def dec(v):
    return (T_DEC, v)


def hexv(v):
    return (T_HEX, v)


def argb(v):
    return (T_ARGB, v)


def dip(v):
    return (T_DIM, (int(v) << 8) | 0x01)


def flt(v):
    return (T_FLOAT, struct.unpack("<I", struct.pack("<f", float(v)))[0])


# ---------------------------------------------------------------- string pool

def string_pool(strings, utf8=True):
    data = bytearray()
    offsets = []
    for s in strings:
        offsets.append(len(data))
        if utf8:
            enc = s.encode("utf-8")
            for n in (len(s), len(enc)):
                if n > 0x7F:
                    data += bytes([0x80 | (n >> 8), n & 0xFF])
                else:
                    data += bytes([n])
            data += enc + b"\x00"
        else:
            enc = s.encode("utf-16-le")
            n = len(enc) // 2
            if n > 0x7FFF:
                data += struct.pack("<HH", 0x8000 | (n >> 16), n & 0xFFFF)
            else:
                data += struct.pack("<H", n)
            data += enc + b"\x00\x00"
    while len(data) % 4:
        data += b"\x00"
    hdr = 28
    strings_start = hdr + 4 * len(strings)
    size = strings_start + len(data)
    out = struct.pack("<HHIIIIII", 0x0001, hdr, size, len(strings), 0,
                      0x100 if utf8 else 0, strings_start, 0)
    out += b"".join(struct.pack("<I", o) for o in offsets)
    return out + bytes(data)


# ---------------------------------------------------------------- binary XML

class El:
    def __init__(self, tag, attrs=None, children=None):
        self.tag = tag
        self.attrs = attrs or []   # (name, value) ; value is str or (type, data)
        self.children = children or []


def axml(root):
    # Collect attribute names that have resource ids, then all other strings.
    res_names = []
    others = []

    def walk(e):
        for n, _ in e.attrs:
            if n in A:
                if n not in res_names:
                    res_names.append(n)
            elif n not in others:
                others.append(n)
        if e.tag not in others:
            others.append(e.tag)
        for _, v in e.attrs:
            if isinstance(v, str) and v not in others:
                others.append(v)
        for c in e.children:
            walk(c)
    walk(root)
    res_names.sort(key=lambda n: A[n])
    for s in ("android", ANDROID_NS):
        if s not in others:
            others.append(s)
    others = [s for s in others if s not in res_names]
    pool = res_names + others
    idx = {s: i for i, s in enumerate(pool)}

    chunks = bytearray()
    chunks += string_pool(pool)
    rmap = struct.pack("<HHI", 0x0180, 8, 8 + 4 * len(res_names)) + b"".join(
        struct.pack("<I", A[n]) for n in res_names)
    chunks += rmap
    ns_body = struct.pack("<IIII", 1, 0xFFFFFFFF, idx["android"], idx[ANDROID_NS])
    chunks += struct.pack("<HHI", 0x0100, 16, 24) + ns_body

    def emit(e):
        attrs = []
        for n, v in e.attrs:
            ns = idx[ANDROID_NS] if n in A else 0xFFFFFFFF
            if isinstance(v, str):
                raw, typ, data = idx[v], T_STR, idx[v]
            else:
                raw, (typ, data) = 0xFFFFFFFF, v
            attrs.append((A.get(n, 0xFFFFFFFF), ns, idx[n], raw, typ, data))
        attrs.sort(key=lambda a: a[0])
        body = struct.pack("<IIIIHHHHHH", 1, 0xFFFFFFFF, 0xFFFFFFFF, idx[e.tag],
                           20, 20, len(attrs), 0, 0, 0)
        for _, ns, name, raw, typ, data in attrs:
            body += struct.pack("<IIIHBBI", ns, name, raw, 8, 0, typ, data)
        out = struct.pack("<HHI", 0x0102, 16, 8 + len(body)) + body
        for c in e.children:
            out += emit(c)
        out += struct.pack("<HHI", 0x0103, 16, 24) + struct.pack(
            "<IIII", 1, 0xFFFFFFFF, 0xFFFFFFFF, idx[e.tag])
        return out

    chunks += emit(root)
    chunks += struct.pack("<HHI", 0x0101, 16, 24) + ns_body
    return struct.pack("<HHI", 0x0003, 8, 8 + len(chunks)) + bytes(chunks)


# ---------------------------------------------------------------- resources.arsc

def arsc(entries, file_strings):
    """entries: {type: [(name, {config: value})]} where value is (type,data),
    ('file', path) or ('style', parent, [(attr, (type,data))])."""
    gpool = list(file_strings)
    types = ["color", "drawable", "mipmap", "string", "style", "xml"]
    keys = []
    for t in types:
        for name, _ in entries.get(t, []):
            keys.append(name)

    def config(night):
        c = bytearray(64)
        struct.pack_into("<I", c, 0, 64)
        if night:
            c[29] = 0x20  # uiMode (screenConfig byte 1): night yes
        return bytes(c)

    body = bytearray()
    for ti, t in enumerate(types):
        tid = ti + 1
        items = entries.get(t, [])
        n = len(items)
        flags = []
        for _, by_cfg in items:
            flags.append(0x1000 if "night" in by_cfg else 0)  # CONFIG_UI_MODE
        spec = struct.pack("<HHIBBHI", 0x0202, 16, 16 + 4 * n, tid, 0, 0, n)
        spec += b"".join(struct.pack("<I", f) for f in flags)
        body += spec
        for cfg in ("", "night"):
            if not any(cfg in by_cfg for _, by_cfg in items):
                continue
            offsets = []
            ents = bytearray()
            for name, by_cfg in items:
                v = by_cfg.get(cfg)
                if v is None:
                    offsets.append(0xFFFFFFFF)
                    continue
                offsets.append(len(ents))
                k = keys.index(name)
                if v[0] == "file":
                    ents += struct.pack("<HHI", 8, 0, k) + struct.pack(
                        "<HBBI", 8, 0, T_STR, gpool.index(v[1]))
                elif v[0] == "str":
                    if v[1] not in gpool:
                        gpool.append(v[1])
                    ents += struct.pack("<HHI", 8, 0, k) + struct.pack(
                        "<HBBI", 8, 0, T_STR, gpool.index(v[1]))
                elif v[0] == "style":
                    maps = sorted(v[2], key=lambda m: A[m[0]])
                    ents += struct.pack("<HHIII", 16, 0x0001, k, v[1], len(maps))
                    for an, (typ, data) in maps:
                        ents += struct.pack("<IHBBI", A[an], 8, 0, typ, data)
                else:
                    ents += struct.pack("<HHI", 8, 0, k) + struct.pack(
                        "<HBBI", 8, 0, v[0], v[1])
            hdr = 20 + 64
            start = hdr + 4 * n
            tchunk = struct.pack("<HHIBBHII", 0x0201, hdr, start + len(ents), tid,
                                 0, 0, n, start) + config(cfg == "night")
            tchunk += b"".join(struct.pack("<I", o) for o in offsets) + bytes(ents)
            body += tchunk

    tpool = string_pool(types)
    kpool = string_pool(keys)
    phdr = 288
    name = PKG.encode("utf-16-le").ljust(256, b"\x00")
    pkg = struct.pack("<HHII", 0x0200, phdr, phdr + len(tpool) + len(kpool) + len(body), 0x7F)
    pkg += name + struct.pack("<IIIII", phdr, len(types), phdr + len(tpool), len(keys), 0)
    assert len(pkg) == phdr
    pkg += tpool + kpool + bytes(body)
    g = string_pool(gpool)
    return struct.pack("<HHII", 0x0002, 12, 12 + len(g) + len(pkg), 1) + g + pkg


# ---------------------------------------------------------------- the app

HOSTS = ["x.com", "www.x.com", "mobile.x.com", "twitter.com", "www.twitter.com",
         "mobile.twitter.com"]


def manifest(vcode, vname):
    act = El("activity", [
        ("name", ".MainActivity"), ("exported", b(True)), ("launchMode", dec(2)),
        ("screenOrientation", dec(-1 & 0xFFFFFFFF)), ("configChanges", hexv(0x40007FFF)),
        ("alwaysRetainTaskState", b(True)), ("windowSoftInputMode", hexv(0x21)),
        ("resizeableActivity", b(True)),
    ], [
        El("intent-filter", [], [
            El("action", [("name", "android.intent.action.MAIN")]),
            El("category", [("name", "android.intent.category.LAUNCHER")]),
        ]),
        El("meta-data", [("name", "android.app.shortcuts"), ("resource", ref("xml/shortcuts"))]),
        El("intent-filter", [("label", "Post on X")], [
            El("action", [("name", "android.intent.action.SEND")]),
            El("category", [("name", "android.intent.category.DEFAULT")]),
            El("data", [("mimeType", "text/plain")]),
        ]),
        El("intent-filter", [], [
            El("action", [("name", "android.intent.action.VIEW")]),
            El("category", [("name", "android.intent.category.DEFAULT")]),
            El("category", [("name", "android.intent.category.BROWSABLE")]),
            El("data", [("scheme", "https")]),
            El("data", [("scheme", "http")]),
        ] + [El("data", [("host", h)]) for h in HOSTS]),
    ])
    svc = El("service", [
        ("name", ".KeepAlive"), ("exported", b(False)),
        ("foregroundServiceType", hexv(0x40000000)),
    ], [
        El("property", [("name", "android.app.PROPERTY_SPECIAL_USE_FGS_SUBTYPE"),
                        ("value", "Keeps the open X page loaded so the app opens instantly and can show new-activity alerts")]),
    ])
    app = El("application", [
        ("theme", ref("style/App")), ("label", "X"), ("icon", ref("mipmap/ic_launcher")),
        ("roundIcon", ref("mipmap/ic_launcher")), ("allowBackup", b(False)),
        ("hardwareAccelerated", b(True)), ("largeHeap", b(True)), ("supportsRtl", b(True)),
        ("usesCleartextTraffic", b(False)),
    ], [
        El("meta-data", [("name", "android.webkit.WebView.MetricsOptOut"), ("value", b(True))]),
        act, svc,
    ])
    perms = ["INTERNET", "ACCESS_NETWORK_STATE", "POST_NOTIFICATIONS", "FOREGROUND_SERVICE",
             "FOREGROUND_SERVICE_SPECIAL_USE"]
    return El("manifest", [
        ("versionCode", dec(vcode)), ("versionName", vname),
        ("compileSdkVersion", dec(34)), ("compileSdkVersionCodename", "14"),
        ("package", PKG), ("platformBuildVersionCode", dec(34)),
        ("platformBuildVersionName", "14"),
    ], [El("uses-sdk", [("minSdkVersion", dec(26)), ("targetSdkVersion", dec(34))])]
       + [El("uses-permission", [("name", "android.permission." + p)]) for p in perms]
       + [app])


def icon_fg():
    def stroke(d, w=7):
        return El("path", [("fillColor", argb(0)), ("pathData", d),
                           ("strokeColor", argb(0xFFFFFFFF)), ("strokeWidth", flt(w)),
                           ("strokeLineCap", dec(1)), ("strokeLineJoin", dec(1))])
    # A plain crossed "x" on dark, sized for the adaptive icon safe zone.
    return El("vector", [("width", dip(108)), ("height", dip(108)),
                         ("viewportWidth", flt(108)), ("viewportHeight", flt(108))],
              [stroke("M40,38 L68,70", 7), stroke("M68,38 L40,70", 7)])


def icon_bg():
    return El("shape", [], [El("solid", [("color", argb(0xFF0F1419))])])


def launcher():
    return El("adaptive-icon", [], [
        El("background", [("drawable", ref("drawable/ic_bg"))]),
        El("foreground", [("drawable", ref("drawable/ic_fg"))]),
    ])


SHORTCUTS = [("home", "string/sc_home", "https://x.com/home"),
             ("search", "string/sc_search", "https://x.com/explore"),
             ("notif", "string/sc_notif", "https://x.com/notifications"),
             ("msgs", "string/sc_msgs", "https://x.com/messages"),
             ("post", "string/sc_post", "https://x.com/compose/post")]


def shortcuts():
    return El("shortcuts", [], [
        El("shortcut", [("shortcutId", sid), ("enabled", b(True)),
                        ("icon", ref("mipmap/ic_launcher")), ("shortcutShortLabel", ref(lab))], [
            El("intent", [("action", "android.intent.action.VIEW"), ("data", url),
                          ("targetPackage", PKG), ("targetClass", PKG + ".MainActivity")]),
        ]) for sid, lab, url in SHORTCUTS])


def main():
    out, vcode, vname = sys.argv[1], int(sys.argv[2]), sys.argv[3]
    files = {
        "res/drawable/ic_bg.xml": icon_bg(),
        "res/drawable/ic_fg.xml": icon_fg(),
        "res/mipmap/ic_launcher.xml": launcher(),
        "res/xml/shortcuts.xml": shortcuts(),
    }
    for path, el in files.items():
        p = os.path.join(out, path)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        open(p, "wb").write(axml(el))
    open(os.path.join(out, "AndroidManifest.xml"), "wb").write(axml(manifest(vcode, vname)))

    def style(light):
        parent = THEME_MATERIAL_LIGHT_NOACTIONBAR if light else THEME_MATERIAL_NOACTIONBAR
        return ("style", parent, [
            ("windowBackground", ref("color/bg")), ("statusBarColor", ref("color/bg")),
            ("navigationBarColor", ref("color/bg")), ("windowLightStatusBar", b(light)),
            ("windowLightNavigationBar", b(light))])
    entries = {
        "color": [("bg", {"": argb(0xFFFFFFFF), "night": argb(0xFF000000)})],
        "drawable": [("ic_bg", {"": ("file", "res/drawable/ic_bg.xml")}),
                     ("ic_fg", {"": ("file", "res/drawable/ic_fg.xml")})],
        "mipmap": [("ic_launcher", {"": ("file", "res/mipmap/ic_launcher.xml")})],
        "string": [("sc_home", {"": ("str", "Home")}), ("sc_search", {"": ("str", "Search")}),
                   ("sc_notif", {"": ("str", "Notifications")}),
                   ("sc_msgs", {"": ("str", "Messages")}), ("sc_post", {"": ("str", "Post")})],
        "style": [("App", {"": style(True), "night": style(False)})],
        "xml": [("shortcuts", {"": ("file", "res/xml/shortcuts.xml")})],
    }
    open(os.path.join(out, "resources.arsc"), "wb").write(arsc(entries, list(files)))


if __name__ == "__main__":
    main()
