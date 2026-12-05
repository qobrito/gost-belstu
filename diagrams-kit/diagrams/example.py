"""Шаблон новой схемы: скопируй файл, переименуй, добавь в make.py.

Порядок работы:
1. Холст – в пунктах листа: ширина не больше 502 пт (ширина текста 177 мм), высота не больше 610 пт;
   альбомная схема (rotated=True) – не больше 610 × 502. Шрифт один: Times New Roman 12 пт (svg.F).
2. Раскладывай сверху вниз с «бегущим» y, высоту блоков считай по строкам: box_h(titled(...)).
3. python3 diagrams/example.py → img/example.svg. save() сам проверит раскладку и размер
   и перечислит нарушения; потом открой SVG и посмотри глазами.
4. В Typst: #diagram("example", [Подпись]) – без масштаба, 12 пт на холсте = 12 пт на листе.
"""
from svg import F, SVG, Flow, box_h, titled


def box(s, x, y, w, title, text=""):
    """Прямоугольник: заголовок полужирным + текст с переносом. Возвращает высоту."""
    rows = titled(title, text, w)
    h = box_h(rows)
    s.box(x, y, w, h, rows)
    return h


def draw():
    s = SVG(502, 600)                        # высоту выставим в конце
    y = 4
    h1 = box(s, 4, y, 170, "Клиент", "браузер или MCP-клиент, отправляет запросы")
    h2 = box(s, 328, y, 170, "Сервер", "принимает запросы и выполняет инструменты")
    mid = y + min(h1, h2) / 2
    s.polyline([(174, mid), (328, mid)], arrow="filled", start_arrow="filled")
    s.text(251, mid - 5, "HTTP, JSON")      # подпись над линией, не на ней
    server_bottom = y + h2
    y += max(h1, h2) + 24

    s.rect(4, y, 494, 70, dash=True, obstacle=False)     # группа: рамка, а не блок – линии входят внутрь
    s.text(12, y + F + 4, "Хранение данных", anchor="start", bold=True)
    s.cylinder(200, y + 14, 110, 46, [("config.json", True)])
    s.polyline([(413, server_bottom), (413, y + 37), (310, y + 37)], arrow="filled")   # ломаная: вниз, к цилиндру
    y += 70 + 20

    # блок-схема: Flow сам держит столбцы, одинаковые блоки и слияние стрелкой в линию
    f = Flow(s, cols=[130, 370], w=200, h=44, top=y)
    start = f.term("Начало")
    d = f.block("dec", "Данные\nкорректны?"); f.down(start, d)
    err = f.block("io", "Сообщение\nоб ошибке", col=1, beside=d); f.side(d, err, "Нет")
    save = f.block("proc", "Сохранить данные"); f.down(d, save, "Да")
    end = f.term("Конец"); f.down(save, end)
    f.join(err, end)                         # ветка входит стрелкой в линию над блоком, без точки

    s.h = end.y + end.h + 4
    s.save("example")


if __name__ == "__main__":
    draw()
