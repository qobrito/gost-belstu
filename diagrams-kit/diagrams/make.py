"""Пересобирает все схемы: python3 diagrams/make.py → img/*.svg.

Каждая схема при сохранении проверяет раскладку (svg.SVG.check). Ошибки всех схем печатаются
вместе, код возврата 1 – если хоть одна схема с нарушениями. После сборки fontcheck проверяет
готовые SVG: только Times New Roman 12 пт, размер не больше области текста."""
import sys

import deployment, example, flow_call, fontcheck, storage, structure, usecase
from svg import LayoutError

failed = False
for m in (example, deployment, structure, flow_call, usecase, storage):
    try:
        m.draw()
        print("готово:", m.__name__)
    except (LayoutError, AssertionError) as e:
        failed = True
        print(f"ОШИБКА в {m.__name__}: {e}", file=sys.stderr)
failed |= not fontcheck.main([])
sys.exit(1 if failed else 0)
