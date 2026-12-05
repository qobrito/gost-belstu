"""Рисунки А.1–А.3 – диаграмма вариантов использования (UML), разделённая на три части.

При 12 пт на лист помещается 12–15 эллипсов, поэтому диаграмма поделена по ролям:
А.1 – гость, пользователь и MCP-клиент; А.2 и А.3 – администратор и локальный пользователь.
Актёр может повторяться на нескольких частях; обобщение рисуется там, где нужны оба актёра."""
from svg import F, LH, SVG, ellipse_edge, rows_size

AX = 44                 # колонка актёров слева
FRAME = (92, 498)       # границы системы по x
BX = 182                # основные варианты
STEP = 40               # шаг вложенных вариантов (однострочный эллипс – 30 пт)
SUB_RX = 88             # полуось вложенных вариантов: одна на рисунок, по самому длинному тексту
SX = FRAME[1] - 6 - SUB_RX
TAG_X = 284             # столбец подписей «include» / «extend»


def frame(s, top, h):
    s.rect(FRAME[0], top, FRAME[1] - FRAME[0], h, fill="none", obstacle=False)


def dashed(s, a, b, label):
    """Пунктирная стрелка от эллипса a к эллипсу b с подписью на белой подложке.
    Возвращает функцию, рисующую подпись: подписи ставятся после всех линий."""
    p1, p2 = ellipse_edge(a, b[:2]), ellipse_edge(b, a[:2])
    pid = s.polyline([p1, p2], dash=True, arrow="open")
    # все подписи – в одном столбце TAG_X между основными и вложенными вариантами
    t = (TAG_X - p1[0]) / (p2[0] - p1[0])
    mx, my = TAG_X, p1[1] + (p2[1] - p1[1]) * t
    return lambda: s.tag(pid, mx, my + 0.3 * F, f"«{label}»")


def assoc(s, actor, e):
    s.polyline([actor.edge(e[:2]), ellipse_edge(e, actor.center)])


def group(s, y, base, subs):
    """Основной вариант и вложенные справа. subs: (текст, 'include' | 'extend').
    y – центр первого вложенного. Возвращает (эллипс основного, y под группой)."""
    n = len(subs)
    e = s.ellipse(BX, y + (n - 1) * STEP / 2, base)
    tags = []
    for i, (text, kind) in enumerate(subs):
        se = s.ellipse(SX, y + i * STEP, text, rx=SUB_RX)
        tags.append(dashed(s, e, se, "include") if kind == "include" else dashed(s, se, e, "extend"))
    for t in tags:
        t()
    return e, y + n * STEP


def generalization(s, child, parent):
    """Обобщение актёров: линия с пустым треугольником у родителя."""
    s.polyline([(child.x, child.top), (parent.x, parent.bottom)], arrow="triangle")


def ell_h(text):
    return rows_size(text)[1] + 18


def draw_users():
    """А.1: гость, пользователь, MCP-клиент."""
    s = SVG(502, 600)
    top = 4
    y = top + 30
    guest = s.actor(AX, y - 14, "Гость")
    assoc(s, guest, s.ellipse(BX, y, "Регистрация\n(если включена)"))
    assoc(s, guest, s.ellipse(BX, y + 52, "Вход по паролю"))

    y += 52 + 50
    out = s.ellipse(BX, y, "Выход из системы")
    tok, y2 = group(s, y + 40, "Работа\nс токенами", [
        ("Просмотр своих токенов", "include"),
        ("Создание токена", "extend"),
        ("Отзыв токена", "extend")])
    run, y2 = group(s, y2, "Исполнение\nинструмента", [
        ("Заполнение параметров", "include"),
        ("Просмотр результата", "include")])
    hide = s.ellipse(BX, y2 + 8, "Скрытие и показ\nинструментов для себя")
    uy = y2 + 8 - 30                    # актёр не выше нижнего своего варианта: связи идут вправо-вверх
    user = s.actor(AX, uy, "Пользователь")
    for e in (out, tok, run, hide):
        assoc(s, user, e)
    generalization(s, user, guest)

    # MCP-клиент действует от имени пользователя по его токену; актёр справа, вне рамки
    y = y2 + 8 + 22 + 40
    lst = s.ellipse(BX, y, "Получение списка\nинструментов")
    call = s.ellipse(BX, y + 52, "Вызов инструмента")
    prop = s.ellipse(BX, y + 104, "Предложение\nинструмента")
    chk = s.ellipse(SX, y + 52, "Проверка\nBearer-токена", rx=SUB_RX)
    tags = [dashed(s, lst, chk, "include"), dashed(s, call, chk, "include"), dashed(s, prop, chk, "include")]
    for t in tags:
        t()
    mcp = s.actor(AX, y + 30, "MCP-клиент")
    for e in (lst, call, prop):
        assoc(s, mcp, e)
    s.h = y + 104 + 22 + 8
    frame(s, top, s.h - top - 4)
    s.save("usecase1")


def draw_admin_tools():
    """А.2: администратор – инструменты и пользователи."""
    s = SVG(502, 600)
    top = 4
    user = s.actor(AX, top + 6, "Пользователь")
    y = top + 24
    tools, y = group(s, y, "Управление\nинструментами", [
        ("Создание и изменение", "extend"),
        ("Удаление", "extend"),
        ("Копирование и вставка", "extend"),
        ("Одобрение предложенного", "extend")])
    users, y = group(s, y + 6, "Управление\nпользователями", [
        ("Просмотр пользователей", "include"),
        ("Добавление, смена пароля", "extend"),
        ("Блокировка, разблокировка", "extend"),
        ("Запрет инструментов", "extend"),
        ("Удаление пользователя", "extend")])
    toks = s.ellipse(BX, y + 14, "Управление токенами\nвсех пользователей")
    ay = toks[1] - 30
    admin = s.actor(AX, ay, "Администратор")
    for e in (tools, users, toks):
        assoc(s, admin, e)
    generalization(s, admin, user)
    s.h = y + 14 + 22 + 8
    frame(s, top, s.h - top - 4)
    s.save("usecase2")


def draw_admin_server():
    """А.3: администратор – сервер и конфигурация; локальный пользователь."""
    s = SVG(502, 600)
    top = 4
    y = top + 22
    conf, y = group(s, y, "Настройка\nсервера", [
        ("Удалённые подключения", "extend"),
        ("Исполнение инструментов", "extend"),
        ("Регистрация", "extend")])
    cfg, y = group(s, y + 6, "Работа\nс конфигурацией", [
        ("Сохранение в файл", "extend"),
        ("Загрузка из файла", "extend"),
        ("Импорт перетаскиванием", "extend")])
    ay = (conf[1] + cfg[1]) / 2 - 24
    admin = s.actor(AX, ay, "Администратор")
    for e in (conf, cfg):
        assoc(s, admin, e)

    ly = y + 30
    grant = s.ellipse(BX, ly, "Назначение и снятие\nправ администратора")
    edit = s.ellipse(BX, ly + 56, "Правка config.json\nна диске")
    local = s.actor(AX, ly + 4, "Локальный\nпользователь")
    for e in (grant, edit):
        assoc(s, local, e)
    generalization(s, local, admin)
    s.h = ly + 56 + 22 + 8
    frame(s, top, s.h - top - 4)
    s.save("usecase3")


def draw():
    draw_users()
    draw_admin_tools()
    draw_admin_server()


if __name__ == "__main__":
    draw()
