#!/usr/bin/env python3
"""Packs the unsigned APK. resources.arsc is stored uncompressed and 4-byte
aligned (Android 11+ refuses to install apps that target it otherwise).
Usage: zipapk.py OUT.apk DIR"""
import os
import struct
import sys
import zipfile

out, src = sys.argv[1], sys.argv[2]
names = []
for base, _, files in os.walk(src):
    for f in files:
        names.append(os.path.relpath(os.path.join(base, f), src))
names.sort(key=lambda n: (n != "AndroidManifest.xml", n))
with zipfile.ZipFile(out, "w") as z:
    for n in names:
        data = open(os.path.join(src, n), "rb").read()
        info = zipfile.ZipInfo(n, date_time=(2026, 1, 1, 0, 0, 0))
        if n == "resources.arsc":
            info.compress_type = zipfile.ZIP_STORED
            # Local header is 30 bytes + name + extra. Use zipalign's extra field
            # (id 0xD935: alignment value, then zero padding) to 4-align the data.
            start = z.fp.tell() + 30 + len(n.encode()) + 6
            pad = (4 - start % 4) % 4
            info.extra = struct.pack("<HHH", 0xD935, 2 + pad, 4) + b"\x00" * pad
        else:
            info.compress_type = zipfile.ZIP_DEFLATED
        z.writestr(info, data)
