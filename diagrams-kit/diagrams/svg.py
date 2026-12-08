"""Мини-библиотека для схем записки: чёрно-белый SVG, Times New Roman 12 пт.

Единица холста – 1 пт на листе. SVG пишется с width="…pt", Typst вставляет его без масштаба
(`image("x.svg")` без width), поэтому font-size="12" на холсте – ровно 12 пт на бумаге.

Каждая схема – свой файл в этой папке, `python3 diagrams/make.py` пересобирает img/*.svg.
При сохранении `save()` проверяет раскладку (см. `check()`): текст за краем холста, текст на линии
или на рамке чужого блока, наложение надписей, линию через блок, пересечение линий без мостика,
размер холста больше области текста. Найденное – ошибка сборки, а не пункт чек-листа.
"""
import math
import os
import subprocess
from html import escape

from PIL import ImageFont

F = 12                  # единственный кегль: Times New Roman 12 пт (требование руководителя, GUIDE.md)
LH = F * 1.2            # межстрочный шаг
SW = 0.75               # толщина линий
FONT = "Times New Roman"

# Область текста gost-belstu: 177 мм в ширину; по высоте – 262 мм минус подпись рисунка и заголовок.
PAGE_W, PAGE_H = 502, 610

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "..", "img")

# ---------- шрифт и замер текста ----------

# Где искать Times New Roman: папка fonts/ шаблона gost-belstu, затем системные (Arch, Debian/Ubuntu),
# затем fc-match. Свою папку можно задать переменной DIAGRAM_FONTS.
_FILES = {
    (False, False): ["Times New Roman.ttf", "times.ttf", "Times_New_Roman.ttf"],
    (True, False): ["Times New Roman Bold.ttf", "timesbd.ttf", "Times_New_Roman_Bold.ttf"],
    (False, True): ["Times New Roman Italic.ttf", "timesi.ttf", "Times_New_Roman_Italic.ttf"],
    (True, True): ["Times New Roman Bold Italic.ttf", "timesbi.ttf", "Times_New_Roman_Bold_Italic.ttf"],
}
FONT_DIRS = [os.environ.get("DIAGRAM_FONTS", ""),
             os.path.join(HERE, "..", "fonts"), os.path.join(HERE, "..", "..", "fonts"),
             "/usr/share/fonts/TTF", "/usr/share/fonts/truetype/msttcorefonts",
             os.path.expanduser("~/.local/share/fonts"), os.path.expanduser("~/.fonts")]
_FONTS = {}


def _find_font(bold, italic):
    for d in filter(None, FONT_DIRS):
        for name in _FILES[(bold, italic)]:
            if os.path.exists(os.path.join(d, name)):
                return os.path.join(d, name)
    style = {(False, False): "Regular", (True, False): "Bold",
             (False, True): "Italic", (True, True): "Bold Italic"}[(bold, italic)]
    try:
        return subprocess.run(["fc-match", "-f", "%{file}", f"{FONT}:style={style}"],
                              capture_output=True, text=True, check=True).stdout
    except (OSError, subprocess.CalledProcessError):
        return None


def _font(bold=False, italic=False):
    key = (bold, italic)
    if key not in _FONTS:
        path = _find_font(bold, italic)
        font = ImageFont.truetype(path, F) if path and os.path.exists(path) else None
        if font is None or font.getname()[0] != FONT:
            raise SystemExit(f"не найден шрифт {FONT} ({'полужирный ' if bold else ''}"
                             f"{'курсив' if italic else 'обычный'}): положи его в fonts/ или допиши папку в FONT_DIRS")
        _FONTS[key] = font
    return _FONTS[key]


def text_width(s, bold=False, italic=False):
    return _font(bold, italic).getlength(s)


def wrap(s, width, bold=False):
    """Переносит строку по словам, чтобы каждая часть была не шире width."""
    out = []
    for para in s.split("\n"):
        line = ""
        for word in para.split(" "):
            cand = word if not line else line + " " + word
            if text_width(cand, bold) <= width or not line:
                line = cand
            else:
                out.append(line)
                line = word
        out.append(line)
    return out


def rows_of(rows):
    """rows: строка (с \\n) или список строк / пар (строка, полужирная)."""
    if isinstance(rows, str):
        rows = rows.split("\n")
    return [(r, False) if isinstance(r, str) else r for r in rows]


def rows_size(rows):
    """Ширина и высота блока строк."""
    rows = rows_of(rows)
    return max(text_width(r, b) for r, b in rows), (len(rows) - 1) * LH + F


PAD = 6     # поле между рамкой и текстом


def titled(title, text, w):
    """Строки блока шириной w: заголовок полужирным + текст с переносом."""
    rows = [(r, True) for r in wrap(title, w - 2 * PAD, True)] if title else []
    return rows + (wrap(text, w - 2 * PAD) if text else [])


def box_h(rows):
    """Высота прямоугольника под строки с полями."""
    return rows_size(rows)[1] + 2 * PAD + 2


# ---------- геометрия ----------

def _seg_dist(p, a, b):
    ax, ay, bx, by = *a, *b
    dx, dy = bx - ax, by - ay
    t = 0 if dx == dy == 0 else max(0, min(1, ((p[0] - ax) * dx + (p[1] - ay) * dy) / (dx * dx + dy * dy)))
    return math.hypot(p[0] - ax - t * dx, p[1] - ay - t * dy)


class Shape:
    """Контур блока: многоугольник или эллипс. inside(p, m): точка глубже m внутри (m < 0 – ближе |m| снаружи)."""

    def __init__(self, poly=None, ellipse=None, obstacle=True, name=""):
        self.poly, self.ellipse, self.obstacle, self.name = poly, ellipse, obstacle, name

    def inside(self, p, m=0):
        if self.ellipse:
            cx, cy, rx, ry = self.ellipse
            if rx + m <= 0 or ry + m <= 0:
                return False
            k = ((p[0] - cx) / (rx - m)) ** 2 + ((p[1] - cy) / (ry - m)) ** 2 if rx > m and ry > m else 2
            return k < 1
        pts, x, y, inn = self.poly, p[0], p[1], False
        for i in range(len(pts)):
            (x1, y1), (x2, y2) = pts[i], pts[i - 1]
            if (y1 > y) != (y2 > y) and x < x1 + (y - y1) * (x2 - x1) / (y2 - y1):
                inn = not inn
        d = min(_seg_dist(p, pts[i], pts[i - 1]) for i in range(len(pts)))
        return (inn and d > m) if m >= 0 else (inn or d < -m)


def _cross(a, b, c, d, eps=0.01):
    """Точка, где отрезки ab и cd пересекаются внутренними точками обоих (не концами), или None."""
    r = (b[0] - a[0], b[1] - a[1])
    s = (d[0] - c[0], d[1] - c[1])
    den = r[0] * s[1] - r[1] * s[0]
    if abs(den) < 1e-9:
        return None
    t = ((c[0] - a[0]) * s[1] - (c[1] - a[1]) * s[0]) / den
    u = ((c[0] - a[0]) * r[1] - (c[1] - a[1]) * r[0]) / den
    la, lc = math.hypot(*r), math.hypot(*s)
    if eps / la < t < 1 - eps / la and eps / lc < u < 1 - eps / lc:
        return (a[0] + t * r[0], a[1] + t * r[1])
    return None


def _overlap(a, b, c, d):
    """Длина наложения коллинеарных отрезков ab и cd."""
    r = (b[0] - a[0], b[1] - a[1])
    la = math.hypot(*r)
    if la == 0 or _seg_dist(c, *_line_ext(a, b)) > 0.3 or _seg_dist(d, *_line_ext(a, b)) > 0.3:
        return 0
    ux, uy = r[0] / la, r[1] / la
    tc = (c[0] - a[0]) * ux + (c[1] - a[1]) * uy
    td = (d[0] - a[0]) * ux + (d[1] - a[1]) * uy
    return max(0, min(la, max(tc, td)) - max(0, min(tc, td)))


def _line_ext(a, b, k=1e4):
    dx, dy = b[0] - a[0], b[1] - a[1]
    return (a[0] - k * dx, a[1] - k * dy), (b[0] + k * dx, b[1] + k * dy)


def _sample(a, b, step=0.5):
    n = max(1, int(math.hypot(b[0] - a[0], b[1] - a[1]) / step))
    return [(a[0] + (b[0] - a[0]) * i / n, a[1] + (b[1] - a[1]) * i / n) for i in range(n + 1)]


class LayoutError(Exception):
    pass


# ---------- холст ----------

class SVG:
    def __init__(self, w, h):
        self.w, self.h = w, h
        self.items = []
        self.segs = []          # (a, b, id линии)
        self.hops = []          # (id линии с мостиком, id пересекаемой, точка)
        self.shapes = []
        self.texts = []         # (x0, y0, x1, y1, строка, id линии, на которой подпись может лежать)
        self._pid = 0

    # ---------- базовые элементы ----------

    def raw(self, s):
        self.items.append(s)

    def text(self, x, y, s, anchor="middle", bold=False, italic=False, on_line=None):
        """Одна строка; y – базовая линия. on_line – id линии, на которой подписи разрешено лежать (tag)."""
        attrs = f'x="{x:.1f}" y="{y:.1f}" font-size="{F}" text-anchor="{anchor}" font-family="{FONT}"'
        if bold:
            attrs += ' font-weight="bold"'
        if italic:
            attrs += ' font-style="italic"'
        self.raw(f'<text {attrs} xml:space="preserve">{escape(s)}</text>')
        w = text_width(s, bold, italic)
        x0 = {"start": x, "middle": x - w / 2, "end": x - w}[anchor]
        self.texts.append((x0, y - 0.68 * F, x0 + w, y + 0.2 * F, s, on_line))

    def lines(self, x, y, rows, anchor="middle", italic=False):
        """Несколько строк, y – базовая линия первой. rows: см. rows_of()."""
        for i, (r, bold) in enumerate(rows_of(rows)):
            self.text(x, y + i * LH, r, anchor, bold, italic)

    def block_text(self, x, y, w, h, rows):
        """Строки по центру прямоугольника."""
        rows = rows_of(rows)
        self.lines(x + w / 2, y + h / 2 - (len(rows) - 1) * LH / 2 + 0.24 * F, rows)

    def rect(self, x, y, w, h, dash=False, rx=0, fill="white", sw=SW, obstacle=True, outline=True):
        """obstacle – линиям нельзя проходить сквозь (блок); outline=False – рамка не учитывается вовсе."""
        d = ' stroke-dasharray="5 3"' if dash else ""
        stroke = f'stroke="black" stroke-width="{sw}"' if sw else 'stroke="none"'
        self.raw(f'<rect x="{x:.1f}" y="{y:.1f}" width="{w:.1f}" height="{h:.1f}" rx="{rx}" fill="{fill}" {stroke}{d}/>')
        if outline:
            self.shape([(x, y), (x + w, y), (x + w, y + h), (x, y + h)], obstacle)

    def polygon(self, pts, obstacle=True, fill="white"):
        p = " ".join(f"{x:.1f},{y:.1f}" for x, y in pts)
        self.raw(f'<polygon points="{p}" fill="{fill}" stroke="black" stroke-width="{SW}"/>')
        self.shape(pts, obstacle)

    def shape(self, poly, obstacle=True):
        self.shapes.append(Shape(poly=list(poly), obstacle=obstacle))

    def polyline(self, pts, dash=False, arrow=None, start_arrow=None, hops=False, check=True):
        """Линия по точкам. arrow / start_arrow: 'filled', 'open' (уголок), 'triangle' (пустой треугольник).
        hops=True – на пересечениях с уже нарисованными линиями ставится «мостик».
        check=False – деталь значка (не участвует в проверках). Возвращает id линии."""
        self._pid += 1
        pid = self._pid
        d = ' stroke-dasharray="5 3"' if dash else ""
        path = f"M{pts[0][0]:.1f},{pts[0][1]:.1f}"
        r = 4
        for a, b in zip(pts, pts[1:]):
            if hops:
                xs = []
                for c, e, other in self.segs:
                    p = _cross(a, b, c, e, eps=r + 1)
                    if p:
                        xs.append((math.hypot(p[0] - a[0], p[1] - a[1]), p, other))
                L = math.hypot(b[0] - a[0], b[1] - a[1])
                ux, uy = (b[0] - a[0]) / L, (b[1] - a[1]) / L
                for _, p, other in sorted(xs):
                    self.hops.append((pid, other, p))
                    path += (f" L{p[0] - ux * r:.1f},{p[1] - uy * r:.1f}"
                             f" A{r},{r} 0 0 {1 if ux - uy > 0 else 0} {p[0] + ux * r:.1f},{p[1] + uy * r:.1f}")
            path += f" L{b[0]:.1f},{b[1]:.1f}"
        self.raw(f'<path d="{path}" fill="none" stroke="black" stroke-width="{SW}"{d}/>')
        if check:
            for a, b in zip(pts, pts[1:]):
                self.segs.append((a, b, pid))
        if arrow:
            self.arrowhead(pts[-2], pts[-1], arrow)
        if start_arrow:
            self.arrowhead(pts[1], pts[0], start_arrow)
        return pid

    def arrowhead(self, a, b, kind, size=7):
        ang = math.atan2(b[1] - a[1], b[0] - a[0])
        w = 0.4 if kind != "triangle" else 0.5
        if kind == "triangle":
            size = 10
        p1 = (b[0] - size * math.cos(ang - w), b[1] - size * math.sin(ang - w))
        p2 = (b[0] - size * math.cos(ang + w), b[1] - size * math.sin(ang + w))
        pts = f"{p1[0]:.1f},{p1[1]:.1f} {b[0]:.1f},{b[1]:.1f} {p2[0]:.1f},{p2[1]:.1f}"
        if kind == "open":
            self.raw(f'<polyline points="{pts}" fill="none" stroke="black" stroke-width="{SW}"/>')
        else:
            fill = "black" if kind == "filled" else "white"
            self.raw(f'<polygon points="{pts}" fill="{fill}" stroke="black" stroke-width="{SW}"/>')

    def tag(self, pid, x, y, s):
        """Подпись связи на белой подложке, лежит на своей линии pid («include», «extend»)."""
        w = text_width(s)
        self.raw(f'<rect x="{x - w / 2 - 2:.1f}" y="{y - 0.75 * F:.1f}" width="{w + 4:.1f}" height="{F:.1f}" fill="white"/>')
        self.text(x, y, s, on_line=pid)

    # ---------- составные элементы ----------

    def box(self, x, y, w, h, rows, dash=False, rx=0):
        self.rect(x, y, w, h, dash=dash, rx=rx)
        self.block_text(x, y, w, h, rows)

    def node(self, x, y, w, h, stereotype, title, rows=(), d=8, hx=None):
        """Узел UML (параллелепипед): «стереотип» и название полужирным в одну строку, rows ниже.
        Узел – рамка-контейнер: линии могут входить внутрь. hx – x начала шапки, если по центру
        её пересекает линия связи (по умолчанию шапка по центру)."""
        self.raw(f'<polygon points="{x:.1f},{y:.1f} {x+d:.1f},{y-d:.1f} {x+w+d:.1f},{y-d:.1f} {x+w+d:.1f},{y+h-d:.1f} '
                 f'{x+w:.1f},{y+h:.1f} {x+w:.1f},{y:.1f}" fill="white" stroke="black" stroke-width="{SW}"/>')
        self.raw(f'<line x1="{x+w:.1f}" y1="{y:.1f}" x2="{x+w+d:.1f}" y2="{y-d:.1f}" stroke="black" stroke-width="{SW}"/>')
        self.shape([(x, y), (x + d, y - d), (x + w + d, y - d), (x + w + d, y + h - d), (x + w, y + h), (x, y + h)], False)
        self.rect(x, y, w, h, outline=False)
        # шапка в одну строку: «стереотип» Название (полужирным), под ней rows
        st, sp = f"«{stereotype}» ", text_width(" ")
        w1, w2 = text_width(st) - sp, text_width(title, True)
        x0 = x + w / 2 - (w1 + sp + w2) / 2 if hx is None else hx
        self.text(x0, y + 4 + F, st.strip(), anchor="start")
        self.text(x0 + w1 + sp, y + 4 + F, title, anchor="start", bold=True)
        if rows:
            self.lines(x + w / 2, y + 4 + F + LH, rows)

    @staticmethod
    def node_head(rows=(), d=8):
        """Высота шапки узла (строка «стереотип» Название и rows) – отступ до вложенного содержимого,
        с учётом верхней грани d вложенного узла."""
        return 4 + F + len(rows_of(list(rows))) * LH + 6 + d

    def component(self, x, y, w, h, rows):
        """Компонент UML: прямоугольник с двумя «ушками» слева."""
        self.rect(x + 6, y, w - 6, h)
        for k in (0.3, 0.6):
            self.rect(x, y + h * k - 4, 12, 8, outline=False)
        self.block_text(x + 12, y, w - 12, h, rows)

    def cylinder(self, x, y, w, h, rows, e=7):
        self.raw(f'<path d="M{x},{y+e} A{w/2},{e} 0 0 1 {x+w},{y+e} L{x+w},{y+h-e} A{w/2},{e} 0 0 1 {x},{y+h-e} Z" '
                 f'fill="white" stroke="black" stroke-width="{SW}"/>')
        self.raw(f'<path d="M{x},{y+e} A{w/2},{e} 0 0 0 {x+w},{y+e}" fill="none" stroke="black" stroke-width="{SW}"/>')
        self.shape([(x, y), (x + w, y), (x + w, y + h), (x, y + h)])
        self.block_text(x, y + e, w, h - e, rows)

    def actor(self, x, y, label):
        """Человечек UML; (x, y) – макушка. Возвращает Actor: top, bottom (низ подписи) и edge(toward) –
        точку на габарите фигуры, от которой рисуются связи. Ставь актёра так, чтобы связи не шли
        круто вниз: иначе линия пересечёт подпись (save() это найдёт)."""
        r = 6
        k = dict(check=False)
        self.raw(f'<circle cx="{x}" cy="{y+r}" r="{r}" fill="white" stroke="black" stroke-width="{SW}"/>')
        self.polyline([(x, y + 2 * r), (x, y + 2 * r + 16)], **k)
        self.polyline([(x - 10, y + 2 * r + 6), (x + 10, y + 2 * r + 6)], **k)
        self.polyline([(x - 9, y + 2 * r + 31), (x, y + 2 * r + 16), (x + 9, y + 2 * r + 31)], **k)
        rows = rows_of(label)
        top = y + 2 * r + 31 + 2
        self.lines(x, top + F * 0.8, rows)
        return Actor(x, y, top - 2, top + (len(rows) - 1) * LH + F + 2)

    def ellipse(self, cx, cy, rows, rx=None, ry=None):
        """Вариант использования: эллипс по размеру текста. Возвращает (cx, cy, rx, ry)."""
        tw, th = rows_size(rows)
        ry = ry or th / 2 + 9
        need = (tw / 2 + 3) / math.sqrt(max(0.05, 1 - ((th / 2 + 2) / ry) ** 2))
        assert rx is None or rx >= need, f"текст не помещается в эллипс: {rows!r}"
        rx = rx or need
        self.raw(f'<ellipse cx="{cx:.1f}" cy="{cy:.1f}" rx="{rx:.1f}" ry="{ry:.1f}" fill="white" stroke="black" stroke-width="{SW}"/>')
        self.shapes.append(Shape(ellipse=(cx, cy, rx, ry)))
        self.block_text(cx - rx, cy - ry, 2 * rx, 2 * ry, rows)
        return (cx, cy, rx, ry)

    def circle(self, cx, cy, r, label=None):
        self.raw(f'<circle cx="{cx:.1f}" cy="{cy:.1f}" r="{r}" fill="white" stroke="black" stroke-width="{SW}"/>')
        self.shapes.append(Shape(ellipse=(cx, cy, r, r)))
        if label:
            self.block_text(cx - r, cy - r, 2 * r, 2 * r, [label])

    # ---------- проверка и вывод ----------

    def check(self, rotated=False):
        """Список нарушений раскладки (пустой – всё хорошо)."""
        bad = []
        mw, mh = (PAGE_H, PAGE_W) if rotated else (PAGE_W, PAGE_H)
        if self.w > mw + 0.5 or self.h > mh + 0.5:
            bad.append(f"холст {self.w:.0f} × {self.h:.0f} пт больше области текста {mw} × {mh} пт: "
                       "сократи или раздели схему (масштабировать нельзя, шрифт станет меньше 12 пт)")
        for x0, y0, x1, y1, s, pid in self.texts:
            grid = [(x0 + (x1 - x0) * i / 6, y0 + (y1 - y0) * j / 2) for i in range(7) for j in range(3)]
            if x0 < 0 or y0 < 0 or x1 > self.w or y1 > self.h:
                bad.append(f"текст «{s}» за краем холста")
            for a, b, lp in self.segs:
                if lp != pid and any(x0 - 1 < p[0] < x1 + 1 and y0 - 1 < p[1] < y1 + 1 for p in _sample(a, b)):
                    bad.append(f"линия проходит через текст «{s}»")
                    break
            for sh in self.shapes:
                if any(sh.inside(p, -1.5) for p in grid) and not all(sh.inside(p, 2) for p in grid):
                    bad.append(f"текст «{s}» налезает на рамку блока")
                    break
        for i, t in enumerate(self.texts):
            for u in self.texts[i + 1:]:
                if t[0] < u[2] and u[0] < t[2] and t[1] < u[3] and u[1] < t[3]:
                    bad.append(f"надписи «{t[4]}» и «{u[4]}» налезают друг на друга")
        for a, b, pid in self.segs:
            for sh in self.shapes:
                if sh.obstacle and any(sh.inside(p, 1.5) for p in _sample(a, b)):
                    bad.append(f"линия {a} → {b} проходит через блок")
                    break
        hopped = {(min(p, q), max(p, q), round(x), round(y)) for p, q, (x, y) in self.hops}
        for i, (a, b, p) in enumerate(self.segs):
            for c, d, q in self.segs[i + 1:]:
                if p == q:
                    continue
                x = _cross(a, b, c, d)
                if x and (min(p, q), max(p, q), round(x[0]), round(x[1])) not in hopped:
                    bad.append(f"пересечение линий без мостика в точке ({x[0]:.0f}, {x[1]:.0f})")
                elif _overlap(a, b, c, d) > 1:
                    bad.append(f"линии наложены друг на друга: {a} → {b} и {c} → {d}")
        return bad

    def save(self, name, rotated=False):
        """Пишет img/<name>.svg и проверяет раскладку; при нарушениях – LayoutError (SVG остаётся для просмотра).
        rotated=True – схема пойдёт в Typst повёрнутой (diagram(..., rotated: true))."""
        os.makedirs(OUT, exist_ok=True)
        path = os.path.join(OUT, name + ".svg")
        body = "\n".join(self.items)
        with open(path, "w", encoding="utf-8") as f:
            f.write(f'<svg xmlns="http://www.w3.org/2000/svg" width="{self.w:.1f}pt" height="{self.h:.1f}pt" '
                    f'viewBox="0 0 {self.w:.1f} {self.h:.1f}"><rect width="100%" height="100%" fill="white"/>\n{body}\n</svg>\n')
        bad = list(dict.fromkeys(self.check(rotated)))
        if bad:
            raise LayoutError(f"{name}.svg:\n  " + "\n  ".join(bad))
        return path


class Actor:
    HW = 12     # полуширина фигуры

    def __init__(self, x, top, feet, bottom):
        self.x, self.top, self.feet, self.bottom = x, top, feet, bottom
        self.center = (x, (top + feet) / 2)

    def edge(self, toward):
        """Точка на габарите фигуры актёра в направлении точки toward."""
        cx, cy = self.center
        dx, dy = toward[0] - cx, toward[1] - cy
        ts = []
        if dx:
            ts.append(self.HW / abs(dx))
        if dy:
            ts.append((self.feet - cy) / abs(dy))
        t = min(ts)
        return (cx + dx * t, cy + dy * t)


def ellipse_edge(e, toward):
    """Точка на границе эллипса e=(cx, cy, rx, ry) в направлении точки toward."""
    cx, cy, rx, ry = e
    dx, dy = toward[0] - cx, toward[1] - cy
    if dx == 0 and dy == 0:
        return (cx, cy)
    t = 1 / math.sqrt((dx / rx) ** 2 + (dy / ry) ** 2)
    return (cx + dx * t, cy + dy * t)


# ---------- блок-схема (ГОСТ 19.701-90) ----------

class Block:
    """Блок блок-схемы: x, y – левый верхний угол; точки входа/выхода – top, bottom, left, right."""

    def __init__(self, kind, x, y, w, h, col, k=0):
        self.kind, self.x, self.y, self.w, self.h, self.col, self.k = kind, x, y, w, h, col, k
        self.cx, self.cy = x + w / 2, y + h / 2
        self.top, self.bottom = (self.cx, y), (self.cx, y + h)
        self.left, self.right = (x + k / 2, self.cy), (x + w - k / 2, self.cy)


class Flow:
    """Блок-схема на сетке столбцов, которая сама соблюдает требования руководителя (GUIDE.md):

    - блоки стоят только в столбцах (центры cols), поэтому визуальные столбики есть всегда;
    - все блоки одного размера w × h; терминаторы «Начало» / «Конец» той же ширины, только ниже;
    - текст обязан помещаться в блок (иначе AssertionError при сборке);
    - у блока один вход: ветки сливаются до блока, стрелкой в линию (join), без точек;
    - схема, не влезающая на лист, рвётся соединителями: кружок с цифрой (1, 2, 3, не буквой),
      в соединитель всегда входит стрелка;
    - линии доходят до контура фигуры: у параллелограмма – до скошенной стороны (Block.left/right).
    """

    TERM_H = 26     # высота терминатора
    CONN_R = 10     # радиус соединителя

    def __init__(self, s, cols, w, h, gap=24, top=4):
        self.s, self.cols, self.w, self.h, self.gap = s, cols, w, h, gap
        self.y = top            # верх следующей строки
        self.last = None        # последний блок основного потока

    # --- размещение ---

    def _place(self, kind, col, rows, beside=None, h=None, w=None):
        w, h = w or self.w, h or self.h
        x = self.cols[col] - w / 2
        if beside is None:
            y = self.y
            self.y = y + h + self.gap
        else:
            y = beside.cy - h / 2
        k = 10 if kind == "io" else 0
        b = Block(kind, x, y, w, h, col, k)
        self._draw(b, rows)
        if beside is None:
            self.last = b
        return b

    def _fits(self, b, rows):
        """Каждая строка текста целиком внутри фигуры с полями."""
        tw_h = rows_size(rows)[1]
        y0 = b.cy - tw_h / 2
        for i, (r, bold) in enumerate(rows_of(rows)):
            hw = text_width(r, bold) / 2 + 3
            top, bot = y0 + i * LH - 1, y0 + i * LH + F + 1
            for yy in (top, bot):
                if b.kind == "dec":
                    room = b.w / 2 * (1 - abs(yy - b.cy) / (b.h / 2))
                elif b.kind == "io":
                    room = (b.w - 2 * b.k) / 2
                elif b.kind == "sub":
                    room = b.w / 2 - 10
                else:
                    room = b.w / 2 - 4
                assert hw <= room and top > b.y and bot < b.y + b.h, \
                    f"текст «{r}» не помещается в блок {b.w:.0f} × {b.h:.0f}: сократи формулировку"

    def _draw(self, b, rows):
        s, x, y, w, h = self.s, b.x, b.y, b.w, b.h
        if b.kind == "term":
            s.rect(x, y, w, h, rx=h / 2)
        elif b.kind in ("proc", "sub"):
            s.rect(x, y, w, h)
            if b.kind == "sub":
                for xx in (x + 7, x + w - 7):
                    s.polyline([(xx, y), (xx, y + h)], check=False)
        elif b.kind == "io":
            s.polygon([(x + b.k, y), (x + w, y), (x + w - b.k, y + h), (x, y + h)])
        elif b.kind == "dec":
            s.polygon([(b.cx, y), (x + w, b.cy), (b.cx, y + h), (x, b.cy)])
        elif b.kind == "conn":
            s.circle(b.cx, b.cy, w / 2, rows)
            return
        self._fits(b, rows)
        s.block_text(x, y, w, h, rows)

    def term(self, text, col=0):
        """«Начало» / «Конец»: той же ширины, что остальные блоки (требование руководителя), но ниже."""
        return self._place("term", col, text, h=self.TERM_H)

    def block(self, kind, text, col=0, beside=None):
        """kind: proc – процесс, sub – предопределённый процесс, io – ввод-вывод, dec – решение.
        beside – поставить в ту же строку, что и данный блок (боковая ветка)."""
        return self._place(kind, col, text, beside)

    def connector(self, number, col=0, beside=None):
        """Соединитель – кружок с номером: цифры, а не буквы (требование руководителя)."""
        assert str(number).isdigit(), f"соединитель «{number}»: нумеруется цифрами"
        d = 2 * self.CONN_R
        letter = str(number)
        return self._place("conn", col, letter, beside, h=d, w=d)

    # --- связи ---

    def _label(self, p, label, side):
        if not label:
            return
        if side == "down":      # у нижнего выхода – слева от линии, чтобы справа оставалось место для слияний
            self.s.text(p[0] - 4, p[1] + F, label, anchor="end")
        else:                   # у бокового выхода – над линией
            self.s.text(p[0] + (4 if side == "right" else -4), p[1] - 4, label,
                        anchor="start" if side == "right" else "end")

    def down(self, a, b, label=None):
        """Стрелка вниз из a в b (один столбец)."""
        assert a.col == b.col, "down(): блоки в разных столбцах"
        self.s.polyline([a.bottom, b.top], arrow="filled")
        self._label(a.bottom, label, "down")

    def side(self, a, b, label=None):
        """Боковой выход a (решение) в блок b той же строки."""
        assert abs(a.cy - b.cy) < 0.1, "side(): блоки в разных строках"
        if b.cx > a.cx:
            self.s.polyline([a.right, b.left], arrow="filled")
            self._label(a.right, label, "right")
        else:
            self.s.polyline([a.left, b.right], arrow="filled")
            self._label(a.left, label, "left")

    def join(self, a, into, label=None, hops=False):
        """Слияние: выход a идёт вниз, затем в линию над блоком into и входит в неё стрелкой
        (без точки, у блока остаётся один вход). Линия над into должна быть нарисована."""
        y = into.y - self.gap / 2
        self.s.polyline([a.bottom, (a.cx, y), (into.cx, y)], arrow="filled", hops=hops)
        self._label(a.bottom, label, "down")
