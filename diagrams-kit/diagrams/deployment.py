"""Рисунок 2.1 – схема развёртывания (UML deployment).

Узлы – контейнеры: сначала считаются высоты содержимого, потом рисуются рамки, затем содержимое поверх."""
from svg import LH, PAD, SVG, box_h, wrap

G = 8                       # отступ вложенного узла от рамки внешнего


def comp_h(w, text):
    return box_h(wrap(text, w - 12 - 2 * PAD))


def comp(s, x, y, w, text):
    """Компонент с переносом текста по ширине; возвращает его высоту."""
    h = comp_h(w, text)
    s.component(x, y, w, h, wrap(text, w - 12 - 2 * PAD))
    return h


def draw():
    s = SVG(502, 600)
    head = SVG.node_head()

    # ---------- клиенты ----------
    y = 12
    lw, rw = 218, 250
    lx, rx = 4, 4 + lw + 18
    web = "Веб-интерфейс (index.html): страницы, формы по JSON Schema, запросы fetch к REST\u00a0API"
    # модель сверху, MCP-клиент снизу: связь с сервером начинается у самого клиента
    cl = ["Языковая модель: выбирает инструмент и аргументы по описаниям из tools/list",
          "MCP-клиент (например, WebUI llama-server, tgpt): JSON-RPC 2.0, Streamable HTTP"]
    ew = lw - 2 * G
    hl = head + head + comp_h(ew - 2 * G, web) + 2 * G
    hr = head + sum(comp_h(rw - 2 * G, t) + G for t in cl) + G
    hc = max(hl, hr)
    s.node(lx, y, lw, hc, "device", "Компьютер пользователя")
    s.node(lx + G, y + head, ew, hc - head - G, "executionEnvironment", "Веб-браузер")
    web_bot = y + 2 * head + comp(s, lx + 2 * G, y + 2 * head, ew - 2 * G, web)
    s.node(rx, y, rw, hc, "device", "Компьютер с MCP-клиентом")
    cy = y + head
    for t in cl:
        cy += comp(s, rx + G, cy, rw - 2 * G, t) + G
    mcp_bot = cy - G
    client_bot = y + hc

    # ---------- сервер ----------
    sy = client_bot + 2 * LH + 14
    comps = ["build/server – HTTP-сервер http.h (HTTP/1.1, один поток, poll с тайм-аутом)",
             "REST API /api/*: вход, токены, инструменты, пользователи, настройки, импорт",
             "MCP /mcp: initialize, server/discover, tools/list, tools/call",
             "Веб-страница /, вшитая при сборке (build/web.h)",
             "Конфигурация в памяти, сессии, атомарная запись файла"]
    box_rows = ["debian:bookworm-slim, сборка в образе", "порт 8080 → 127.0.0.1:8080 хоста"]
    cw, pw = 200, 100                               # компоненты сервера и процессы инструментов
    ch = SVG.node_head(box_rows)
    dx, kx = 4 + G, 4 + 2 * G                       # Docker Engine, контейнер
    kw = G + cw + 14 + pw + G
    lane = 10                                       # дорожка под шапкой контейнера для связи MCP-клиента
    tops, cy = [], sy + 2 * head + ch + lane
    for t in comps:
        tops.append(cy)
        cy += comp_h(cw, t) + 4
    bottom = cy + G - 6
    x1, x2 = lx + 30, kx + kw - 16                  # линии связей клиентов с контейнером
    s.node(4, sy, 486, bottom - sy + 2 * G, "device", "Сервер (Linux)", hx=x1 + 12)
    s.node(dx, sy + head, 470, bottom - sy - head + G, "executionEnvironment", "Docker Engine", hx=x1 + 12)
    s.node(kx, sy + 2 * head, kw, bottom - sy - 2 * head, "container", "mcp (образ mcp-tools)", box_rows)
    for t, text in zip(tops, comps):
        comp(s, kx + G, t, cw, text)
    # процессы инструментов – внутри контейнера, справа от сервера
    px = kx + G + cw + 14
    ph = comp(s, px, tops[0], pw, "Процессы инструментов: sh, python3, curl")
    s.polyline([(kx + G + cw, tops[0] + 16), (px + 6, tops[0] + 16)], arrow="open")
    s.lines(px + pw / 2, tops[0] + ph + 18, ["fork / exec,", "своя группа", "процессов,", "тайм-аут"])

    # том с конфигурацией – в Docker, вне контейнера
    vx, vw = kx + kw + 14, 470 + dx - (kx + kw + 14) - G
    last = tops[-1] + comp_h(cw, comps[-1]) / 2
    vh = 66
    s.cylinder(vx, last - vh / 2, vw, vh, ["«volume»", ("mcp-data", True), "/data/config.json"])
    s.polyline([(kx + G + cw, last), (vx, last)], dash=True, arrow="open")
    s.lines(vx + vw / 2, last - vh / 2 - 4 * LH, ["чтение и запись", "через rename,", "проверка", "раз в секунду"])
    s.h = bottom + 2 * G + 4

    # ---------- связи клиентов: от компонента-клиента до компонента build/server, со стрелкой ----------
    s.polyline([(x1, web_bot), (x1, tops[0])], arrow="open")
    s.lines(x1 + 5, client_bot + 4 + 12, ["HTTP :8080", "страница, REST API"], anchor="start")
    ly = tops[0] - lane / 2
    s.polyline([(x2, mcp_bot), (x2, ly), (kx + G + cw - 24, ly), (kx + G + cw - 24, tops[0])], arrow="open")
    s.lines(x2 + 5, client_bot + 4 + 12, ["HTTP :8080, POST /mcp", "Bearer-токен"], anchor="start")
    s.save("deployment")


if __name__ == "__main__":
    draw()
