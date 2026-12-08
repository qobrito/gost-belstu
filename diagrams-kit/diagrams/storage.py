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


def tree(s, src, trunk_x, targets, src_kind="one"):
    """Связь одного поля (PK) с несколькими (FK): от строки поля src отрезок до общей вертикали trunk_x,
    от неё – ветка к строке каждого поля targets [(x, y, kind)]. Линия начинается и кончается ровно
    у строки своего поля: руководитель требует, чтобы было видно, от какого поля к какому идёт связь."""
    sgn = lambda v: (v > 0) - (v < 0)
    ys = [src[1]] + [t[1] for t in targets]
    for p, kind in [(src, src_kind)] + [((x, y), k) for x, y, k in targets]:
        assert abs(trunk_x - p[0]) >= END, f"короткий участок у таблицы {p}: значок ляжет на изгиб"
        s.polyline([p, (trunk_x, p[1])], hops=True)
        end(s, p, (sgn(trunk_x - p[0]), 0), kind)
    s.polyline([(trunk_x, min(ys)), (trunk_x, max(ys))], hops=True)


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
        ("", "exec_timeout_sec"), ("", "admin_only"), ("", "hidden")], TW=TW3)
    py = bottom(Y, 8) + 40
    params = table(s, X3, py, "tools.params", [
        ("PK,FK", "tool"), ("PK", "name"), ("", "type"), ("", "description"), ("", "default"), ("", "overrides")], TW=TW3)

    # users.name – поле user в tokens, sessions, blocked_tools, hidden_tools
    L = X1 + TW
    tree(s, (X2, users(0)), X2 - 40, [
        (L, tokens(1), "zero_many"), (L, sessions(1), "zero_many"),
        (X2, blocked(0), "zero_many"), (X2, hidden(0), "zero_many")])
    # tools.name – поле tool в blocked_tools, hidden_tools, local_hidden_tools
    R = X2 + TW
    tree(s, (X3, tools(0)), R + 50, [
        (R, blocked(1), "zero_many"), (R, hidden(1), "zero_many"), (R, local_hidden(0), "zero_one")])
    # tools.name – tools.params.tool: справа от таблиц
    tree(s, (X3 + TW3, tools(0)), X3 + TW3 + 28, [(X3 + TW3, params(0), "zero_many")])

    s.h = max(bottom(py, 6), bottom(ly, 2), bottom(sy, 3)) + 4
    s.save("storage", rotated=True)


if __name__ == "__main__":
    draw()
