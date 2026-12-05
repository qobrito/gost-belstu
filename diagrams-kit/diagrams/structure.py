"""Рисунок 2.2 – структурная схема приложения: слои (пунктирные рамки), модули, направление вызовов."""
from svg import SVG, F, LH, box_h, titled

X0, X1 = 4, 498             # края холста с отступом
GP = 8                      # поле внутри группы
GT = F + 12                 # высота заголовка группы
GAP = 14                    # промежуток между блоками в ряду


def group(s, x, y, w, h, title, tx=None):
    """Пунктирная рамка слоя; tx – x начала заголовка, если в левый угол приходит стрелка."""
    s.rect(x, y, w, h, dash=True, obstacle=False)
    s.text(tx if tx is not None else x + GP, y + F + 4, title, anchor="start", bold=True)


def box(s, x, y, w, h, title, text=""):
    s.box(x, y, w, h, titled(title, text, w))


def need(w, *items):
    """Высота ряда: самый высокий из блоков (title, text) шириной w."""
    return max(box_h(titled(t, x, w)) for t, x in items)


def arrow(s, pts, both=False, hops=False):
    s.polyline(pts, arrow="filled", start_arrow="filled" if both else None, hops=hops)


def draw():
    s = SVG(502, 600)
    W = X1 - X0

    # ---------- отображение ----------
    cw = (W - 2 * GP - 3 * GAP) / 4                     # четыре колонки
    cx = [X0 + GP + i * (cw + GAP) for i in range(4)]
    pages = ("Страницы", "«Инструменты», «Токены», «Пользователи», «Настройки», вход")
    api_js = ("api()", "fetch к REST API, ошибки → сообщения")
    mcp_cl = ("MCP-клиент", "JSON-RPC 2.0, Streamable HTTP, Bearer-токен")
    h1 = need(cw, pages, api_js, mcp_cl, ("field()", "формы по схеме"))
    y = 4
    top = y + GT
    group(s, X0, y, W, GT + h1 + GP, "Отображение – браузер и MCP-клиент")
    box(s, cx[0], top, cw, h1, *pages)
    hh = (h1 - 8) / 2
    box(s, cx[1], top, cw, hh, "field()", "формы по схеме")
    box(s, cx[1], top + hh + 8, cw, hh, "Окно импорта", "файл, буфер")
    box(s, cx[2], top, cw, h1, *api_js)
    box(s, cx[3], top, cw, h1, *mcp_cl)
    m1, m2 = top + hh / 2, top + hh + 8 + hh / 2
    arrow(s, [(cx[0] + cw, m1), (cx[1], m1)])
    arrow(s, [(cx[0] + cw, m2), (cx[1], m2)])
    arrow(s, [(cx[1] + cw, m1), (cx[2], m1)])
    arrow(s, [(cx[1] + cw, m2), (cx[2], m2)])
    y = top + h1 + GP

    # ---------- транспорт ----------
    ty = y + 2 * LH + 10                                # место под подписи стрелок
    http = ("http.h – HTTP/1.1-сервер (один поток)", "приём соединений, разбор запроса, cookie, poll с тайм-аутом")
    hh = box_h(titled(*http, W))
    box(s, X0, ty, W, hh, *http)
    xa, xb, xc = cx[0] + 20, cx[2] + cw / 2, cx[3] + cw / 2
    arrow(s, [(xa, ty), (xa, top + h1)])
    s.lines(xa + 5, y + F + 2, ["GET /", "(build/web.h)"], anchor="start")
    arrow(s, [(xb, top + h1), (xb, ty)], both=True)
    s.lines(xb + 5, y + F + 2, ["REST API,", "JSON"], anchor="start")
    arrow(s, [(xc, top + h1), (xc, ty)], both=True)
    s.lines(xc + 5, y + F + 2, ["POST", "/mcp"], anchor="start")
    y = ty + hh + 18
    main = ("main.c – промежуточные обработчики и маршруты", "журнал, Origin и CORS, маршруты /api/*, /mcp, /; главный цикл")
    mh = box_h(titled(*main, W))
    box(s, X0, y, W, mh, *main)
    arrow(s, [(X0 + W / 2, ty + hh), (X0 + W / 2, y)])
    y += mh + 20
    main_bot = y - 20

    # ---------- бизнес-логика ----------
    cw = (W - 2 * GP - 2 * GAP) / 3                     # три колонки
    cx = [X0 + GP + i * (cw + GAP) for i in range(3)]
    api_c = ("api.c – REST API", "вход, токены, инструменты, пользователи, настройки, импорт")
    mcp_c = ("mcp.c – MCP", "initialize, server/discover, ping, tools/list, tools/call")
    auth = ("auth.c – роли", "локальный / удалённый, пароли, сессии, токены")
    crypto = ("crypto.c", "SHA-256, HMAC, PBKDF2, системный ГСЧ")
    tools = ("tools.c", "доступ, проверка, подстановка, запуск")
    ww = (W - 2 * GP - GAP) / 2                         # в верхнем ряду два блока пошире
    wx = [X0 + GP, X1 - GP - ww]
    r1 = need(ww, api_c, mcp_c)
    r2 = need(cw, auth, crypto, tools)
    gy = y
    a_top = gy + GT
    b_top = a_top + r1 + 32
    gh = b_top + r2 + GP - gy
    group(s, X0, gy, W, gh, "Бизнес-логика – src/*.c", tx=cx[1])
    box(s, wx[0], a_top, ww, r1, *api_c)
    box(s, wx[1], a_top, ww, r1, *mcp_c)
    box(s, cx[0], b_top, cw, r2, *auth)
    box(s, cx[1], b_top, cw, r2, *crypto)
    box(s, cx[2], b_top, cw, r2, *tools)
    arrow(s, [(cx[0] + cw / 2, main_bot), (cx[0] + cw / 2, a_top)])         # main → api.c
    arrow(s, [(cx[2] + cw / 2, main_bot), (cx[2] + cw / 2, a_top)])             # main → mcp.c
    a_bot = a_top + r1
    arrow(s, [(cx[0] + cw * 0.3, a_bot), (cx[0] + cw * 0.3, b_top)])          # api → auth
    arrow(s, [(cx[2] + cw * 0.7, a_bot), (cx[2] + cw * 0.7, b_top)])          # mcp → tools
    ya, yb = a_bot + 11, a_bot + 23
    arrow(s, [(cx[0] + cw * 0.8, a_bot), (cx[0] + cw * 0.8, ya), (cx[2] + cw * 0.45, ya), (cx[2] + cw * 0.45, b_top)])  # api → tools
    arrow(s, [(cx[2] + cw * 0.2, a_bot), (cx[2] + cw * 0.2, yb), (cx[0] + cw * 0.6, yb), (cx[0] + cw * 0.6, b_top)],
          hops=True)                                                          # mcp → auth, с мостиком
    mid = b_top + r2 / 2
    arrow(s, [(cx[0] + cw, mid), (cx[1], mid)])                               # auth → crypto
    y = gy + gh

    # ---------- хранение ----------
    sy = y + LH + 10
    sw = cx[1] + cw - X0                                # группа под двумя левыми колонками
    iw = [72, sw - 2 * GP - 2 * GAP - 72 - 96 - 10, 96]      # Сессии, config.c, config.json
    ix = [X0 + GP, X0 + GP + iw[0] + GAP, X0 + sw - GP - iw[2]]       # между config.c и config.json – 24 пт
    sess = ("Сессии", "массив в памяти auth.c")
    conf = ("config.c", "дерево g_cfg, проверка, атомарная запись, слежение за файлом")
    json = titled("config.json", "settings, tools, users, tokens", iw[2])
    ch = max(need(iw[0], sess), need(iw[1], conf), box_h(json) + 14)
    group(s, X0, sy, sw, GT + ch + GP, "Хранение данных", tx=ix[1] + iw[1] / 2 + 8)
    it = sy + GT
    box(s, ix[0], it, iw[0], ch, *sess)
    box(s, ix[1], it, iw[1], ch, *conf)
    s.cylinder(ix[2], it, iw[2], ch, json)
    arrow(s, [(ix[1] + iw[1], it + ch / 2), (ix[2], it + ch / 2)], both=True)
    xs = ix[0] + iw[0] / 2
    arrow(s, [(xs, b_top + r2), (xs, it)])                                    # auth → сессии
    xcfg = ix[1] + iw[1] / 2
    arrow(s, [(xcfg, y), (xcfg, it)])                                         # бизнес-логика → config.c
    s.text(xcfg + 5, y + F + 1, "cfg_get, cfg_find, cfg_changed", anchor="start")
    proc = ("Процессы ОС", "fork/exec, sh -c, тайм-аут группы")
    box(s, cx[2], it, cw, need(cw, proc), *proc)
    arrow(s, [(cx[2] + cw / 2, b_top + r2), (cx[2] + cw / 2, it)])            # tools → процессы
    s.h = sy + GT + ch + GP + 4
    s.save("structure")


if __name__ == "__main__":
    draw()
