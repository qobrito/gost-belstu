"""Рисунок 2.3 – блок-схема алгоритма вызова инструмента (tools_call и call_command в src/tools.c).

При 12 пт алгоритм не помещается на один лист, поэтому он разбит на две части соединителем «А».
Ветки ошибок уходят в соединитель «Б» перед «Конец», встроенная функция – в «В» перед «Ответ».
Столбцы: 0 – основной поток, 1 – боковые блоки (ошибки, действия), 2 – соединители.
"""
from svg import SVG, Flow

COLS = [114, 360, 490]
W, H = 220, 50


def error(f, dec, label, text):
    """Ветка ошибки: блок вывода сбоку от решения и соединитель «Б» справа от него."""
    e = f.block("io", text, col=1, beside=dec)
    f.side(dec, e, label)
    c = f.connector("Б", col=2, beside=e)
    f.s.polyline([e.right, c.left], arrow="filled")


def part1():
    s = SVG(502, 600)
    f = Flow(s, COLS, W, H)
    b0 = f.term("Начало")
    b1 = f.block("io", "Запрос: имя инструмента,\nаргументы"); f.down(b0, b1)
    b2 = f.block("sub", "Определить пользователя\n(auth_identify)"); f.down(b1, b2)
    d1 = f.block("dec", "Инструмент есть\nи доступен?"); f.down(b2, d1)
    error(f, d1, "Нет", "Unknown tool (MCP),\n404 (REST)")
    d2 = f.block("dec", "Предложен\nи не одобрен?"); f.down(d1, d2, "Да")
    error(f, d2, "Да", "Ошибка: ещё\nне одобрен")
    d3 = f.block("dec", "Скрыт\nпользователем?"); f.down(d2, d3, "Нет")
    error(f, d3, "Да", "Ошибка: инструмент\nскрыт")
    d4 = f.block("dec", "Исполнение\nвключено?"); f.down(d3, d4, "Нет")
    error(f, d4, "Нет", "Ошибка: выполнение\nотключено")
    d5 = f.block("dec", "Встроенная\nфункция?"); f.down(d4, d5, "Да")
    c = f.block("proc", "Вызвать функцию\nна C", col=1, beside=d5); f.side(d5, c, "Да")
    v = f.connector("В", col=2, beside=c); s.polyline([c.right, v.left], arrow="filled")
    a = f.connector("А"); f.down(d5, a, "Нет")
    s.h = a.y + a.h + 4
    s.save("flow_call1")


def part2():
    s = SVG(502, 600)
    f = Flow(s, COLS, W, H)
    a = f.connector("А")
    b1 = f.block("proc", "Разобрать команду\nи параметры (tool_resolve)"); f.down(a, b1)
    d6 = f.block("dec", "Аргументы\nкорректны?"); f.down(b1, d6)
    error(f, d6, "Нет", "Ошибка\nв аргументах")
    b2 = f.block("proc", "Подставить значения\nс экранированием"); f.down(d6, b2, "Да")
    b3 = f.block("sub", "Запустить процесс, читать\nвывод с тайм-аутом"); f.down(b2, b3)
    d7 = f.block("dec", "Тайм-аут\nистёк?"); f.down(b3, d7)
    k = f.block("proc", "Завершить группу\nпроцессов", col=1, beside=d7); f.side(d7, k, "Да")
    b4 = f.block("proc", "Добавить к выводу код\nзавершения или тайм-аут"); f.down(d7, b4, "Нет")
    f.join(k, b4)
    v = f.connector("В", col=1, beside=b4)
    b5 = f.block("io", "Ответ: текст,\nisError"); f.down(b4, b5)
    f.join(v, b5)
    e = f.connector("Б", col=1, beside=b5)
    end = f.term("Конец"); f.down(b5, end)
    f.join(e, end)
    s.h = end.y + end.h + 4
    s.save("flow_call2")


def draw():
    part1()
    part2()


if __name__ == "__main__":
    draw()
