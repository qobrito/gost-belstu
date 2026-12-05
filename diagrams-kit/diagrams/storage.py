"""Рисунок Б.1 – логическая схема хранилища данных (config.json и сессии в памяти), нотация IE.

Схема альбомная (diagram(..., rotated: true)): холст до 610 × 502 пт. При 12 пт колонка типов
не помещается, поэтому таблица – «ключ | поле», а типы приведены в таблицах полей в тексте записки.
Таблица settings связей не имеет и на схеме не показана (она тоже описана в тексте)."""
from svg import F, SVG, text_width

TW = 118           # ширина таблицы
TW3 = 138          # таблицы tools: длинные имена полей
KW = 44            # колонка ключей
HH = F + 10        # заголовок
RH = F + 5         # строка
END = 26           # длина прямого участка у таблицы под значок кратности


def table(s, x, y, name, rows, dash=False, note=None, TW=TW):
    """rows: (ключ, поле). Возвращает функцию: номер строки → y её середины."""
    h = HH + RH * len(rows) + 4
    s.rect(x, y, TW, h, dash=dash)
    s.polyline([(x, y + HH), (x + TW, y + HH)], check=False)
    s.polyline([(x + KW, y + HH), (x + KW, y + h)], check=False)
    s.text(x + TW / 2, y + HH - 7, name, bold=True)
    if note:
        s.text(x + TW / 2, y - 5, note, italic=True)
    for i, (key, field) in enumerate(rows):
        ry = y + HH + 2 + RH * i + RH / 2 + 0.33 * F
        if key:
            s.text(x + 4, ry, key, anchor="start", bold=True)
        s.text(x + KW + 5, ry, field, anchor="start")
        assert KW + 5 + text_width(field) < TW - 3 and text_width(key, True) < KW - 6, f"не помещается: {key} {field}"
    return lambda i: y + HH + 2 + RH * i + RH / 2


def bottom(y, n):
    return y + HH + RH * n + 4


def end(s, p, d, kind):
    """Конец связи в точке p, d – направление от таблицы наружу (±1, 0) или (0, ±1).
    kind: 'one' – ровно один, 'zero_many' – ноль или много, 'zero_one' – ноль или один, 'one_many' – один или много."""
    px, py = p
    dx, dy = d
    nx, ny = -dy, dx                          # перпендикуляр
    a = F / 2                                 # полуразмах значков от кегля

    def bar(t):
        s.polyline([(px + dx * t + nx * a, py + dy * t + ny * a), (px + dx * t - nx * a, py + dy * t - ny * a)], check=False)

    if kind in ("one", "one_many"):
        bar(F * 0.6)
    if kind == "one":
        bar(F)
    if kind in ("zero_many", "zero_one"):
        r = F * 0.35
        cx, cy = px + dx * (F * 1.15 + r), py + dy * (F * 1.15 + r)
        s.raw(f'<circle cx="{cx:.1f}" cy="{cy:.1f}" r="{r:.1f}" fill="white" stroke="black" stroke-width="0.75"/>')
    if kind == "zero_one":
        bar(F * 0.6)
    if kind in ("zero_many", "one_many"):
        tip = (px + dx * F, py + dy * F)
        s.polyline([(px + nx * a, py + ny * a), tip, (px - nx * a, py - ny * a)], check=False)


def link(s, pts, a_kind, b_kind):
    s.polyline(pts, hops=True)
    sgn = lambda v: (v > 0) - (v < 0)
    for (p, q), kind in (((pts[0], pts[1]), a_kind), ((pts[-1], pts[-2]), b_kind)):
        assert abs(q[0] - p[0]) + abs(q[1] - p[1]) >= END, f"короткий участок у таблицы {p} → {q}: значок ляжет на изгиб"
        end(s, p, (sgn(q[0] - p[0]), sgn(q[1] - p[1])), kind)


def draw():
    X1 = 4
    X2 = X1 + TW + 80
    X3 = X2 + TW + 94
    s = SVG(X3 + TW3 + 32, 100)
    Y = 34

    tokens = table(s, X1, Y, "tokens", [
        ("PK", "id"), ("FK", "user"), ("", "name"), ("", "hash"), ("", "created")])
    sy = bottom(Y, 5) + 40
    sessions = table(s, X1, sy, "sessions", [
        ("PK", "sid"), ("FK", "user"), ("", "expires")], dash=True, note="только в памяти")

    users = table(s, X2, Y, "users", [
        ("PK", "name"), ("", "password"), ("", "admin"), ("", "blocked")])
    by = bottom(Y, 4) + 40
    blocked = table(s, X2, by, "users.blocked_tools", [("PK,FK", "user"), ("PK,FK", "tool")])
    hy = bottom(by, 2) + 24
    hidden = table(s, X2, hy, "users.hidden_tools", [("PK,FK", "user"), ("PK,FK", "tool"), ("", "hidden")])
    ly = bottom(hy, 3) + 24
    local_hidden = table(s, X2, ly, "local_hidden_tools", [("PK,FK", "tool"), ("", "hidden")])

    tools = table(s, X3, Y, "tools", [
        ("PK", "name"), ("", "description"), ("", "command"), ("", "command_sh"), ("", "builtin"),
        ("", "exec_timeout_sec"), ("", "admin_only"), ("", "hidden"), ("", "pending"), ("FK", "proposed_by")], TW=TW3)
    py = bottom(Y, 10) + 40
    table(s, X3, py, "tools.params", [
        ("PK,FK", "tool"), ("PK", "name"), ("", "type"), ("", "description"), ("", "default"), ("", "overrides")], TW=TW3)

    # users – tokens, sessions, hidden_tools: дорожки между первой и второй колонками
    L = X1 + TW
    link(s, [(X2, users(0)), (X2 - 40, users(0)), (X2 - 40, tokens(1)), (L, tokens(1))], "one", "zero_many")
    link(s, [(X2, users(2)), (X2 - 52, users(2)), (X2 - 52, sessions(1)), (L, sessions(1))], "one", "zero_many")
    link(s, [(X2, users(3)), (X2 - 28, users(3)), (X2 - 28, hidden(0)), (X2, hidden(0))], "one", "zero_many")
    # users – blocked_tools: прямо вниз
    link(s, [(X2 + TW / 2, bottom(Y, 4)), (X2 + TW / 2, by)], "one", "zero_many")
    # tools – blocked_tools, hidden_tools, local_hidden_tools: дорожки между второй и третьей колонками.
    # Чем ниже таблица, тем дальше от неё дорожка: тогда горизонтали не пересекают чужие вертикали.
    R = X2 + TW
    link(s, [(X3, tools(0)), (R + 34, tools(0)), (R + 34, blocked(1)), (R, blocked(1))], "one", "zero_many")
    link(s, [(X3, tools(2)), (R + 50, tools(2)), (R + 50, hidden(1)), (R, hidden(1))], "one", "zero_many")
    link(s, [(X3, tools(5)), (R + 66, tools(5)), (R + 66, local_hidden(0)), (R, local_hidden(0))], "one", "zero_one")
    # tools – params
    link(s, [(X3 + TW3 / 2, bottom(Y, 10)), (X3 + TW3 / 2, py)], "one", "zero_many")
    # users – tools.proposed_by (предложение через propose_tool): поверху и справа
    top = 8
    link(s, [(X2 + TW - 30, Y), (X2 + TW - 30, top), (X3 + TW3 + 28, top), (X3 + TW3 + 28, tools(9)),
             (X3 + TW3, tools(9))], "zero_one", "zero_many")

    s.h = max(bottom(py, 6), bottom(ly, 2), bottom(sy, 3)) + 4
    s.save("storage", rotated=True)


if __name__ == "__main__":
    draw()
