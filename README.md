## Что это?

Это стили для [Typst](https://typst.app/) для Белорусского Государственного Технологического Университета.

Это не официальный репозиторий, тут могут быть ошибки и несостыковочки.

В конце файла `gost-belstu.typ` есть инструкции для агентов, о том как лучше оформлять записку.

## Как установить?

### Шрифты

По ГОСТу вам нужны будут шрифты `Times New Roman` и `Courier New`.

### Пакет

Файл `gost-belstu.typ` можно просто скопировать куда угодно – у него нет зависимостей.

Скачать последнюю версию можно так:
(Linux, macOS, Windows CMD):
```sh
curl -L -o gost-belstu.typ https://raw.githubusercontent.com/qobrito/gost-belstu/refs/heads/main/gost-belstu.typ
```

PowerShell:
```powershell
curl.exe -L -o gost-belstu.typ https://raw.githubusercontent.com/qobrito/gost-belstu/refs/heads/main/gost-belstu.typ
```

## Как использовать?

Чтобы применить стили, подключите эту библиотеку и передайте всё содержимое документа функции `styles` (`#show: it => gost.styles(it)`), вот:
```typ
#import "gost-belstu.typ" as gost

#show: it => gost.styles(it);
// для отладки можно использовать:
// #show: gost.styles-debug
```

## Для агентов

В репозитории есть папка `diagrams-kit/` – набор для схем пояснительной записки (схема развёртывания,
структурная схема, блок-схема по ГОСТ 19.701-90, диаграмма вариантов использования, ER-схема). Схемы
рисуются кодом на Python (`diagrams-kit/diagrams/svg.py`) в SVG: Times New Roman 12 пт, холст в пунктах
листа, в Typst вставляются без масштаба функцией `diagram` из `diagrams-kit/typst/figures.typ`.

- Требования руководителя к схемам и как их выполнять – `diagrams-kit/GUIDE.md`, раздел «Требования руководителя».
- Сборка и проверка всех схем: `python3 diagrams-kit/diagrams/make.py` (нужен Pillow и шрифт Times New Roman).
  Нарушения раскладки (линия через текст или блок, пересечение без мостика, схема больше листа) – ошибка сборки.
- `diagrams-kit/img/*.svg` – результат сборки, их не правят руками и не хранят в git.
