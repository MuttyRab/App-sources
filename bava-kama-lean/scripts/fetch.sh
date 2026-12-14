#!/usr/bin/env bash
# Download the sources from Sefaria into ./data (not committed). Licenses:
#   Bavli, Wikisource edition: CC-BY-SA      Tanakh, "Tanach with Text Only": public domain
#   Mishnah, ed. Romm Vilna 1913: public domain   Kaufmann manuscript (Be'eri): public domain
set -euo pipefail
API=https://www.sefaria.org/api/v3/texts
mkdir -p data/ws data/tanakh data/mishnah
for d in $(seq 2 119); do for s in a b; do
  f=data/ws/$d$s.json; [ -s "$f" ] && continue
  curl -sS --retry 5 --retry-all-errors "$API/Bava_Kamma.$d$s?version=hebrew|Wikisource%20Talmud%20Bavli" -o "$f"; sleep 0.25
done; done
for b in Genesis Exodus Leviticus Numbers Deuteronomy Joshua Judges I_Samuel II_Samuel I_Kings II_Kings Isaiah Jeremiah Ezekiel Hosea Joel Amos Obadiah Jonah Micah Nahum Habakkuk Zephaniah Haggai Zechariah Malachi Psalms Proverbs Job Song_of_Songs Ruth Lamentations Ecclesiastes Esther Daniel Ezra Nehemiah I_Chronicles II_Chronicles; do
  curl -sS --retry 5 --retry-all-errors "$API/$b?version=hebrew|Tanach%20with%20Text%20Only" -o "data/tanakh/$b.json"; sleep 0.25
done
curl -sS "$API/Mishnah_Bava_Kamma?version=hebrew|Mishnah,%20ed.%20Romm,%20Vilna%201913" -o data/mishnah/vilna.json
curl -sS "$API/Mishnah_Bava_Kamma?version=hebrew|Mishnah%20based%20on%20the%20Kaufmann%20manuscript,%20edited%20by%20Dan%20Be'eri" -o data/mishnah/kaufmann.json
