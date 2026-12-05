"""Проверка готовых схем по требованиям руководителя (GUIDE.md): весь текст – Times New Roman 12 пт, схема помещается
в область текста без масштаба (502 × 610 пт, повёрнутая – 610 × 502 пт).

    python3 diagrams/fontcheck.py                 # все img/*.svg
    python3 diagrams/fontcheck.py img/storage.svg

Typst вставляет SVG в натуральную величину (image("x.svg") без width), поэтому размеры
и кегль в SVG – ровно то, что будет на листе. Если схема не помещается, её делят или сокращают,
а не масштабируют.
"""
import glob
import os
import re
import sys

PAGE_W, PAGE_H = 502, 610
FONT, SIZE = "Times New Roman", 12


def check(path):
    """Список нарушений и пометка о повороте ('' / 'только повёрнутой')."""
    src = open(path, encoding="utf-8").read()
    bad = []
    m = re.search(r'<svg[^>]*\swidth="([\d.]+)pt"[^>]*\sheight="([\d.]+)pt"', src)
    if not m:
        return ["размер холста не в пунктах (нужно width=\"…pt\"): Typst вставит схему с масштабом"], ""
    w, h = float(m.group(1)), float(m.group(2))
    for t in re.findall(r"<text\b[^>]*>", src):
        fam = re.search(r'font-family="([^"]*)"', t)
        size = re.search(r'font-size="([^"]*)"', t)
        if not fam or fam.group(1) != FONT:
            bad.append(f"шрифт {fam.group(1) if fam else '?'} вместо {FONT}: {t}")
        if not size or float(size.group(1)) != SIZE:
            bad.append(f"кегль {size.group(1) if size else '?'} вместо {SIZE}: {t}")
    note = ""
    if w > PAGE_W + 0.5 or h > PAGE_H + 0.5:
        if w <= PAGE_H + 0.5 and h <= PAGE_W + 0.5:
            note = "только повёрнутой (diagram(..., rotated: true))"
        else:
            bad.append(f"{w:.0f} × {h:.0f} пт не помещается в область текста ни прямо, ни повёрнутой")
    return bad, note


def main(argv):
    here = os.path.dirname(os.path.abspath(__file__))
    files = argv or sorted(glob.glob(os.path.join(here, "..", "img", "*.svg")))
    ok = True
    for f in files:
        bad, note = check(f)
        name = os.path.basename(f)
        if bad:
            ok = False
            print(f"{name}: НАРУШЕНИЯ", *bad, sep="\n  ")
        else:
            print(f"{name}: ok" + (f", {note}" if note else ""))
    return ok


if __name__ == "__main__":
    sys.exit(0 if main(sys.argv[1:]) else 1)
