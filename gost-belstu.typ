/*

«ГОСТ»  БГТУ.

новую версию можно получить так:
```sh
curl -L -o gost-belstu.typ https://raw.githubusercontent.com/qobrito/gost-belstu/refs/heads/main/gost-belstu.typ
```

модель для подражания: https://elib.belstu.by/bitstream/123456789/66626/3/%D0%9F%D0%BE%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D0%B5%20%D0%BE%20%D0%9A%D0%9F%20%D0%91%D0%93%D0%A2%D0%A3%202024.pdf

схемы для записки: в git-репозитории шаблона (https://github.com/qobrito/gost-belstu) есть папка
diagrams-kit/ – набор для схем (развёртывание, структурная, блок-схема по ГОСТ 19.701-90, варианты
использования, ER). Схемы рисуются кодом на Python в SVG Times New Roman 12 пт и вставляются в Typst
без масштаба функцией diagram из diagrams-kit/typst/figures.typ; см. diagrams-kit/GUIDE.md.

*/

// TODO: проверить как правильно оформлять содержание (outline)
// TODO: список использованных источников

// TODO: styles-debug: сделать предупреждения для неправильно оформленных списков
// TODO: styles-debug: сделать предупреждения для русской «и», «щ» и «ъ» при беларусском языке, и для беларусской «Ў» при русском языке


#let default-font-name = "Times New Roman";
#let font-size = 14pt;

// из требований следует что нужно использовать именно times для набора формул, но моя версия times не дружит с формулами, поэтому использую заглушки,
// TODO: разобраться с шрифтом формул
#let math-font-names = ("TeX Gyre Termes Math", "New Computer Modern Math", default-font-name);
// размер индексов в формулах (8.13)
#let math-index-size = 9pt;

// размер заголовков
#let font-heading-size = font-size;

// отступ между строк
#let line-indent = 6pt;

// отступ между абзацами такой-же, как отступ между строк
#let paragraph-spacing = line-indent;

// абзацный отступ
#let paragraph-indent = 12.5mm;

// отступ у заголовков такой-же как и абзацный отступ
#let heading-indent = paragraph-indent;

// отступ у списков такой-же как и абзацный отступ
#let list-indent = paragraph-indent;

// отступ у формул
#let spacing-gost_any-equation = 12pt;
#let spacing-gost_equation-any = 12pt;

#let spacing-gost-page-margin-left = 23mm;
#let spacing-gost-page-margin-right = 10mm;
#let spacing-gost-page-margin-top = 20mm;
#let spacing-gost-page-margin-bottom = 15mm;

// последняя страница раздела должна быть заполнена не меньше чем на page-fill-last-min
// TODO: перепроверить источник
#let page-fill-last-min = 25%;
// на остальных страницах раздела пустой низ высотой больше page-fill-max-empty считается пустотой
// TODO: перепроверить источник
#let page-fill-max-empty = 2 * (font-size + line-indent);


// [ ]  8.3.1 Текст пояснительной записки разделяют на разделы и подразделы, а при необходимости – на пункты и подпункты в соответствии с ГОСТ 2.105 или ГОСТ 7.32.
// [ ]  8.3.2 Каждый раздел, подраздел и пункт должен иметь заголовок. Заголовки разделов, подразделов и пунктов записываются строчными буквами (кроме первой прописной) с абзацного отступа, равного 12,5 мм. Перенос слов в заголовках не допускается. Точку в конце заголовка не ставят. Если заголовок состоит из двух предложений, их разделяют точкой.
// [ ]  8.3.3 Заголовки разделов, подразделов и пунктов выполняются шрифтом основного текста и выделяются полужирным шрифтом. Заголовки разделов должны быть отделены от текста интервалом в 18 пт, заголовки подразделов и пунктов: сверху – интервалом в 18 пт, снизу – интервалом в 12 пт. Соседние, последовательно записанные заголовки раздела и подраздела следует отделять друг от друга интервалом 12 пт, а подраздела и пункта – интервалом 6 пт.
// [ ]  8.3.4 Подпункты заголовков не имеют и записываются текстом с абзацного отступа. Подпункты не разделяются между собой дополнительными интервалами.

#let spacing-gost_any-h1 = 0pt;
#let spacing-gost_h1-any = 18pt;

#let spacing-gost_any-h2 = 18pt;
#let spacing-gost_h2-any = 12pt;

#let spacing-gost_any-h3 = 18pt;
#let spacing-gost_h3-any = 12pt;

#let spacing-gost_any-h4 = 18pt;
#let spacing-gost_h4-any = 12pt;

#let spacing-gost_h1-h2 = 12pt;
#let spacing-gost_h2-h3 = 6pt;
#let spacing-gost_h3-h4 = 6pt; // сомнительный источник

#let place-spacing_h1-h2 = {}             // deprecated
#let spacing_h1-h2 = place-spacing_h1-h2; // deprecated
#let place-spacing_h2-h3 = {}             // deprecated
#let spacing_h2-h3 = place-spacing_h2-h3; // deprecated
#let place-spacing_h3-h4 = {}             // deprecated
#let spacing_h3-h4 = place-spacing_h3-h4; // deprecated

#let spacing-gost_any-figure = 14pt;
#let spacing-gost_figure-any = 14pt;

// Размер шрифта подписей изображений figure.caption: рисунков, таблиц, листингов и т.д.
#let caption-size = 12pt;

// Толщина линий таблицы.
// TODO: проверить, какая толщина линий таблиц требуется (Положение её не указывает);
// сейчас 1pt, как у таблиц Typst по умолчанию
#let table-stroke-thickness = 1pt;

// Внутренний отступ ячейки таблицы (от линий до текста) со всех сторон.
// TODO: проверить, какой отступ требуется; сейчас 5pt, как у таблиц Typst по умолчанию
#let table-cell-inset = 5pt;

// Отступ от надписи «Продолжение таблицы x.y» до таблицы.
// TODO: проверить, какой отступ требуется
#let spacing-gost_table-continuation = 6pt;


// deprecated
#let heading-unmarked(body) = align(center)[#heading(
  level: 1,
  numbering: none,
)[#body]];

// deprecated
#let heading-unlisted = heading-unmarked;

#let style-italze-latin(body) = {
  show regex("\p{script=Latin}+"): it => text(style: "italic")[#it.text]

  body
}


#let style-fix-common-styling-issues(body, lang) = {

  // без моноширных излишеств: встроенный код набирается тем же шрифтом и кеглем,
  // что и окружающий текст (14 pt в абзаце, 12 pt в таблице).
  // Typst сам уменьшает кегль кода до 0,8 от окружающего (0.8em), и это правило
  // работает уже внутри уменьшенного кегля, поэтому 1em / 0.8 — кегль окружающего текста.
  show raw.where(block: false): it => text(font: default-font-name, size: 1em / 0.8, it.text)

  // без жирного текста
  show strong: it => it.body

  // без курсива
  show emph: it => it.body

  // заменять «ё» на «е», если язык русский
  show "ё": it => if lang == "ru" { "е" } else { it }
  show "Ё": it => if lang == "ru" { "Е" } else { it }

  // TODO: проверять, есть ли символ двоеточия перед списком
  // TODO: проверять, не заканчивается ли раздел списком или figure
  // TODO: проверять, стоит ли ссылка на источник именно в конце предложения, перед точкой, а не в его середине (руководитель)

  body
}



#let tr(ru, be) = context {
       if text.lang == "be" { be } 
  else if text.lang == "ru" { ru } 
  else { 
    panic("language \"" + text.lang + "\" is not supported")
  }
}

// Пояснение символов формулы (8.8.5).
// «где» продолжает предложение, поэтому пишется без абзацного отступа и без двоеточия.
// Первое определение идёт сразу после «где », каждое следующее — с новой строки
// с отступом, равным ширине «где » вместе с пробелом. С тем же отступом продолжаются
// и перенесённые строки длинного определения.
//
//   #gost.where[$Q$ -- тепловой поток, Вт;][$K$ -- коэффициент теплопередачи, Вт/(м#super[2]·К).]
#let where(..defs) = context {
  let word = tr[где][дзе]
  // measure[где ] отбрасывает пробел в конце, поэтому пробел — через sym.space
  let w = measure[#word#sym.space].width
  // «где» в box точной ширины: при выравнивании по ширине пробел после «где»
  // растягивался бы, и первое определение начиналось бы правее остальных
  par(first-line-indent: 0pt, hanging-indent: w)[#box(width: w, word)#defs.pos().join(linebreak())]
}

//---------- Стиль списка использованных источников (CSL) ----------//

// 7.3.7 Список источников нумеруется арабскими цифрами без точки и печатается с абзацного
// отступа (перенесённые строки – от левого поля).
//
// Это стиль gost-r-7-0-5-2008-numeric из репозитория стилей CSL
// (https://github.com/citation-style-language/styles, автор Yurkin Maxim и др.,
// лицензия CC BY-SA 3.0 – она действует на этот блок, а не на весь шаблон).
// Изменения gost-belstu (помечены в XML комментариями «gost-belstu:»):
// - убран second-field-align: записи выводятся обычными абзацами;
// - номер без точки (7.3.7), перед ним невидимый символ U+2063: правило в styles()
//   заменяет его абзацным отступом;
// - «Фамилия, И. О.» в заголовке записи и разделитель областей «. – », как в образце
//   Положения (приложение Е, ГОСТ 7.1).
#let bibliography-style = bytes(```xml
<?xml version="1.0" encoding="utf-8"?>
<style xmlns="http://purl.org/net/xbiblio/csl" class="in-text" version="1.0" demote-non-dropping-particle="sort-only" page-range-format="expanded" default-locale="ru-RU">
  <info>
    <title>gost-belstu: GOST R 7.0.5-2008 (numeric), BSTU</title>
    <id>gost-belstu-numeric</id>
    <link href="http://www.zotero.org/styles/gost-r-7-0-5-2008-numeric" rel="self"/>
    <link href="http://protect.gost.ru/document.aspx?control=7&amp;id=173511" rel="documentation"/>
    <author>
      <name>Yurkin Maxim</name>
      <email>yurkin@gmail.com</email>
      <uri>http://sites.google.com/site/yurkin/</uri>
    </author>
    <contributor>
      <name>Andrew Voynov</name>
      <uri>https://codeberg.org/Andrew15-5</uri>
    </contributor>
    <contributor>
      <name>gost-belstu (изменения под Положение о КП БГТУ 2024, 7.3.7)</name>
    </contributor>
    <category citation-format="numeric"/>
    <category field="generic-base"/>
    <summary>This style is independent from style "GOST-R-7.0.5-2008", and the main difference is that this is numeric, contrary to author-date. The structure of these two styles is also very different. !!! IMPORTANT !!! Citations are numeric, order of bibliography is in order of citations, default locale is "ru-RU".

    Стиль основан на ГОСТ Р 7.0.5-2008 и ГОСТ 7.1.2003. Основная проблема сейчас &#8212; это локализация терминов (С., Т., под ред., и др. ... или соответственно P., Vol., ed., et al.). В принципе это работает и контролируется полем  default-locale (выше, во второй строчке). Для русского надо заменить на "ru-RU". Это определяет одни настройки для всей библиографии. Однако, идеальное решение &#8212; это выбирать язык локализации терминов в зависимости от языка записи (как и предписывает ГОСТ). Это невозможно сделать в рамках Zotero 4.0 и CSL 1.0, но уже сейчас что-то можно сделать в рамках MultiLingual Zotero &#8212; см. например http://forums.zotero.org/discussion/18482/multilingual-zotero-fields-and-csl-variables. Typst позволяет изменять локаль библиографии и цитат, используя поле lang элемента text.

    И последнее, патенты по умолчанию представлены как USA, поскольку в CSL 1.0 нет переменной, соответствующей полю country в базе Zotero 4.0+. Надеюсь, это будет исправлено в будущих версиях.</summary>
    <published>2010-03-22T10:40:00+06:00</published>
    <updated>2025-09-29T20:34:00+00:00</updated>
    <rights license="http://creativecommons.org/licenses/by-sa/3.0/">This work is licensed under a Creative Commons Attribution-ShareAlike 3.0 License</rights>
  </info>
  <!-- Local terms -->
  <locale>
    <terms>
      <!-- В русской литературе встречается как "номер", так и "выпуск", а иногда и то, и то. При этом в Zotero есть только одно поле issue. В ГОСТ рекомендуется использовать то обозначение (№ или вып.), которое используется в самом документе. Но это сделать нереально, поэтому везде (при любом языке) используем №. -->
      <term name="issue" form="symbol">№</term>
    </terms>
  </locale>
  <locale xml:lang="en">
    <terms>
      <term name="online">electronic resource</term>
      <!-- not exactly the correct term, but the most suitable one -->
      <term name="letter" form="short">pat.</term>
      <!-- using completely irrelevant term to localize "pat." -->
      <term name="editor" form="verb-short">ed.</term>
      <term name="translator" form="verb-short">trans.</term>
    </terms>
  </locale>
  <locale xml:lang="ru">
    <terms>
      <term name="online">электронный ресурс</term>
      <term name="letter" form="short">пат.</term>
      <!-- Английские варианты следующих терминов в ГОСТ не указаны, поэтому в английской локали (выше) остаются те, что есть по-умолчанию. -->
      <term name="accessed">дата обращения</term>
      <term name="editor" form="verb-short">под ред.</term>
      <!-- Поскольку порядковые числительные используются только для "изд.", то достаточно одного простого определения, но в принципе это должно полностью определяться локалью, включая род терминов. -->
      <term name="ordinal">-е</term>
    </terms>
  </locale>
  <!-- Macros -->
  <macro name="editor-translator">
    <names variable="editor translator" delimiter="; ">
      <label form="verb-short" suffix=" "/>
      <name name-as-sort-order="all" sort-separator=" " initialize-with=". " delimiter=", " delimiter-precedes-last="always"/>
    </names>
  </macro>
  <macro name="author">
    <!-- gost-belstu: «Фамилия, И. О.» – запятая после фамилии, как в образце Положения (ГОСТ 7.1) -->
    <names variable="author">
      <name name-as-sort-order="all" sort-separator=", " initialize-with=". " delimiter=", " delimiter-precedes-last="always"/>
    </names>
  </macro>
  <macro name="title">
    <choose>
      <if type="webpage post-weblog" match="any">
        <!-- Adds "[Electronic resource]" or Russian equivalent after the title. -->
        <text variable="title" suffix=" "/>
        <text term="online" text-case="capitalize-first" prefix="[" suffix="]"/>
      </if>
      <else>
        <text variable="title"/>
      </else>
    </choose>
  </macro>
  <macro name="edition">
    <choose>
      <if is-numeric="edition">
        <group delimiter=" ">
          <number variable="edition" form="ordinal"/>
          <text term="edition" form="short"/>
        </group>
      </if>
      <else>
        <text variable="edition"/>
      </else>
    </choose>
  </macro>
  <macro name="type-number">
    <!-- Document type and number (thesis, patent, report, thesis, manuscript, ...) -->
    <choose>
      <if type="patent">
        <text term="letter" form="short"/>
        <!-- USA should be replaced by country variable when supported by CSL. However, it is not clear how it will be localized. -->
        <text variable="number" prefix=" " suffix=" USA"/>
      </if>
      <else>
        <!-- This is used for entries like 'Report', 'PhD thesis', 'submitted to ...' (for manuscripts). -->
        <group delimiter=" ">
          <text variable="genre"/>
          <text variable="number"/>
        </group>
      </else>
    </choose>
  </macro>
  <macro name="container">
    <choose>
      <!-- Special field for short form of container title is only available for journal papers. However, Word plugin (and potentially other CSL processors) has the option to automatically abbreviate (all) container titles. In most cases (other than journal papers) that is not desirable. Unfortunately, testing for variable="container-title-short" does not help, since the above option effectively creates this variable (probably, this can be considered as a bug of CSL processor). So we use abbreviated titles (either manual or automatic) only for journal papers. -->
      <if type="article-journal">
        <text variable="container-title" form="short"/>
      </if>
      <else>
        <text variable="container-title"/>
      </else>
    </choose>
  </macro>
  <macro name="publisher">
    <!-- Includes place. -->
    <group delimiter=": ">
      <text variable="publisher-place"/>
      <text variable="publisher"/>
    </group>
  </macro>
  <macro name="issued-year">
    <date variable="issued">
      <date-part name="year"/>
    </date>
  </macro>
  <macro name="locators">
    <!-- Volume and issue -->
    <group delimiter=", ">
      <group delimiter=" ">
        <text term="volume" form="short" text-case="capitalize-first"/>
        <text variable="volume"/>
      </group>
      <group delimiter=" ">
        <text term="issue" form="symbol"/>
        <text variable="issue"/>
      </group>
    </group>
  </macro>
  <macro name="page">
    <!-- It is assumed that fields "page" and "# of Pages" do not exist simultaneously. -->
    <group delimiter=" ">
      <label variable="page" form="short" text-case="capitalize-first" plural="never"/>
      <text variable="page"/>
    </group>
    <group delimiter=" ">
      <text variable="number-of-pages"/>
      <text term="page" form="short"/>
    </group>
  </macro>
  <macro name="access">
    <!-- Only for webpages and post-weblogs. -->
    <choose>
      <if type="webpage post-weblog" match="any">
        <choose>
          <if variable="URL">
            <text variable="URL" prefix="URL: "/>
            <group prefix=" (" suffix=")" delimiter=": ">
              <text term="accessed"/>
              <!-- Localized date is not used here, since we prefer the Russian date style for entries of all languages. -->
              <date variable="accessed">
                <date-part name="day" suffix="." form="numeric-leading-zeros"/>
                <date-part name="month" suffix="." form="numeric-leading-zeros"/>
                <date-part name="year"/>
              </date>
            </group>
          </if>
        </choose>
      </if>
    </choose>
  </macro>
  <!-- Citation -->
  <citation collapse="citation-number">
    <sort>
      <key variable="citation-number"/>
    </sort>
    <layout prefix="[" suffix="]" delimiter=",">
      <text variable="citation-number"/>
      <!-- Следующее должно неплохо работать для многих случаев, но точность отображения терминов (с., т., ч. и т. п.) определяется файлом русской локали, который не всегда совпадает с ГОСТ. -->
      <group prefix=", " delimiter=" ">
        <label variable="locator" form="short" plural="never"/>
        <text variable="locator"/>
      </group>
    </layout>
  </citation>
  <!-- Bibliography -->
  <!-- Опции "et-al..." в следующей строчке описывают требования ГОСТ, но не полностью. В ГОСТ прописано, что от 1 до 3 авторов указываются полностью и в "заголовке", т. е. в начале записи перед названием, а 4 и более сокращаются с помощью "и др." и указываются только в "сведениях об ответственности", т. е. после названия. В этом стиле я сознательно сделал выбор в пользу упрощения (авторы всегда указываются вначале), чтобы не уродовать библиографию. -->
  <bibliography et-al-min="4" et-al-use-first="1" entry-spacing="0">
    <layout suffix=".">
      <!-- gost-belstu: номер без точки (7.3.7); U+2063 перед ним шаблон заменяет абзацным отступом -->
      <text variable="citation-number" prefix="&#x2063;" suffix=" "/>
      <!-- Комментарии ниже даны в соответствии с терминами, определёнными в ГОСТ. -->
      <!-- gost-belstu: области описания разделяются «. – », как в образце Положения (ГОСТ 7.1);
           перед тире неразрывный пробел, чтобы строка не начиналась с тире -->
      <group delimiter=".&#160;– ">
        <group>
          <group delimiter=". ">
            <text macro="author"/>
            <!-- Заголовок с указанием авторов -->
            <text macro="title"/>
            <!-- Заглавие -->
          </group>
          <text macro="type-number" prefix=": "/>
          <!-- Сведения, относящиеся к заглавию -->
          <text macro="container" prefix=" // "/>
          <text macro="edition" prefix=". "/>
          <!-- Издание -->
          <!-- Предполагается, что редакторы и переводчики относятся к конкретному изданию, поэтому указываются после номера издания. -->
          <text macro="editor-translator" prefix=" / "/>
          <!-- Ответственность -->
        </group>
        <group delimiter=", ">
          <!-- Выходные данные -->
          <text macro="publisher"/>
          <text macro="issued-year"/>
        </group>
        <!-- Сведения о местоположении составной части в документе или физические характеристики -->
        <text macro="locators"/>
        <text macro="page"/>
        <text macro="access"/>
        <!-- URL -->
      </group>
    </layout>
  </bibliography>
</style>
```.text)

#let styles(content, italize-latin: false, lang: "ru", fix-common-styling-issues: true, figure-frame: true) = {


  //---------- Общее ----------//

  if lang != "ru" and lang != "be" {
    panic("язык \"" + lang + "\" не поддерживается, используйте либо \"ru\" (русский), либо \"be\" (беларусский)");
  }

  set text(
    font: default-font-name,
    font-size,
    lang: lang,
    fallback: false, // false на случай если не будут найдены нужные глифы в шрифте или не найдётся шрифт — это будет ясно видно
    hyphenate: true, // Добавляет переносы слов
  );

  set page("a4", margin: (left: spacing-gost-page-margin-left, right: spacing-gost-page-margin-right, top: spacing-gost-page-margin-top, bottom: spacing-gost-page-margin-bottom), numbering: "1", number-align: right + top);

  set par(
    first-line-indent: (
      amount: paragraph-indent,
      all: true,
    ), // абзацный отступ
    
    leading: line-indent, // остступ между абзацных строк
    justify: true, // растягивание текста по всей ширине документа
    spacing: paragraph-spacing,
  );

  set page(numbering: "1");


  //---------- Содержание ----------//
  
  // Страница (страницы) содержания не нумеруется но счётчик страниц идёт, поэтому следующая страница получает номер с учётом содержания.
  // page() сам начинает и заканчивает страницу, поэтому разрыв перед введением не удваивается.
  show outline: it => {
    show heading: set align(center)
    page(numbering: none, it)
  }

  // Многострочная строка содержания: отступ по уровню вложенности только у первой
  // строки, перенесённые строки начинаются от левого поля.
  // По умолчанию Typst делает висячий отступ (перенос выравнивается по тексту после номера),
  // поэтому строка собирается вручную: отступ уровня через h(), затем номер и it.inner()
  // (название + заполнитель из точек + номер страницы).
  // Отступ уровня — сумма ширин номеров родительских заголовков с пробелами,
  // т. е. номер подраздела стоит под началом названия раздела, как и по умолчанию.
  show outline.entry: it => link(it.element.location(), block(width: 100%, context {
    set par(first-line-indent: 0pt, hanging-indent: 0pt)
    let gap = 0.5em
    let parents = query(heading.where(outlined: true).before(it.element.location()))
    let indent = 0pt
    let level = it.level - 1
    for h in parents.rev() {
      if level == 0 { break }
      if h.level == level {
        if h.numbering != none {
          indent += measure(numbering(h.numbering, ..counter(heading).at(h.location()))).width + gap
        }
        level -= 1
      }
    }
    h(indent)
    let prefix = it.prefix()
    if prefix != none { prefix; h(gap) }
    it.inner()
  }))


  //---------- Перечисления ----------//

  let list-marker = [--]
  let body-indent = 2pt

  let enum-symbols = ("0", "а", "б", "в", "г", "д", "е", "ж", "и", "к", "л", "м", "н", "п", "р", "с", "т", "у", "ф", "х", "ц", "ч", "ш", "щ", "э", "ю", "я")
  let get-enum-symbol(n) = if n >= enum-symbols.len() { n - enum-symbols.len() + 1 } else { enum-symbols.at(n) }

  set list(marker: list-marker, body-indent: body-indent)
  set enum(body-indent: body-indent)

  // 8.6: вид пункта зависит только от уровня вложенности,
  // а не от того, написан список через «-» (list) или «+» (enum):
  //   1-й уровень — тире, 2-й — а), б), в), 3-й и глубже — 1), 2), 3)
  let gost-list-label(level, n) = if level == 0 {
    list-marker
  } else if level == 1 {
    [#get-enum-symbol(n))]
  } else {
    [#n)]
  }

  let depth = state("belstu-gost_list-depth", 0) // общий для list и enum

  // start — номер первого пункта; у enum каждый пункт может задать свой номер
  let gost-list(it, start) = context {
    let d = depth.get()
    let x = (d + 1) * paragraph-indent
    let n = start

    for item in it.children {
      if item.has("number") and item.number != auto { n = item.number }
      let label = gost-list-label(d, n)
      let hang = x + measure(label).width + it.body-indent

      block(spacing: if it.tight { par.leading } else { par.spacing })[
        #set par(hanging-indent: hang, first-line-indent: 0pt)
        #h(x)#label#h(it.body-indent)#{
          depth.update(k => k + 1)
          item.body
          depth.update(k => k - 1)
        }
      ]
      n += 1
    }
  }

  show list: it => gost-list(it, 1)
  show enum: it => gost-list(it, if it.start == auto { 1 } else { it.start })


  //---------- Формулы ----------//

  show math.equation: set text(font: math-font-names)
  // индексы размером math-index-size (8.13); нижние индексы курсивом
  // (латиница в формулах и так курсивом, а это делает курсивом и кириллицу в кавычках: F_"ор")
  show math.attach: it => {
    let mark = metadata("gost-math-index")
    let is-done(x) = x == none or (x.func() == [].func() and x.children.len() > 0 and x.children.first() == mark)
    let keys = ("t", "b", "tr", "br").filter(k => it.at(k, default: none) != none)
    if keys.all(k => is-done(it.at(k))) { return it }
    let fields = it.fields()
    let base = fields.remove("base")
    for k in keys {
      let style = if k in ("b", "br") { (style: "italic") } else { (:) }
      // math.display: иначе Typst дополнительно уменьшает индекс (~74 %)
      fields.insert(k, [#mark#math.display(text(size: math-index-size, ..style, fields.at(k)))])
    }
    math.attach(base, ..fields)
  }
  show math.equation.where(block: true): set block(above: spacing-gost_any-equation, below: spacing-gost_equation-any)
  show math.equation: set math.equation(numbering: n => context {
    // в разделе с ненумерованным заголовком (Введение, Заключение и т.п.)
    // номер раздела не добавляется, чтобы не совпадать с предыдущим разделом
    let h1 = query(selector(heading.where(level: 1)).before(here()))
    if h1.len() > 0 and h1.last().numbering == none {
      text(font: default-font-name, numbering("(1)", n))
    } else {
      text(font: default-font-name, numbering("(1.1)", counter(heading).get().first(), n))
    }
  })



  //---------- Разделы ----------//

  set heading(numbering: "1.1")
  show heading: set text(font-heading-size)

  // «Каждый раздел, подраздел и пункт должен иметь заголовок. Заголовки разделов, подразделов и пунктов записываются строчными буквами (кроме первой прописной) с абзацного отступа, равного 12,5 мм.» — стр. 14
  // Многострочный заголовок: абзацный отступ только у первой строки,
  // вторая и следующие строки начинаются от левого поля.
  // Поэтому отступ — это h() внутри строки, а номер выводится вручную
  // (встроенная отрисовка заголовка делает висячий отступ после номера).
  // Заголовки из unnumbered-titles (ниже) сюда не попадают: их правило
  // объявлено позже, выводит только it.body и само центрирует его через h(1fr).
  show heading: it => block(width: 100%, {
    // justify: false — как у встроенного заголовка (без растягивания пробелов)
    set par(first-line-indent: 0pt, hanging-indent: 0pt, justify: false)
    h(paragraph-indent)
    if it.numbering != none {
      counter(heading).display(it.numbering)
      h(0.3em)
    }
    it.body
  });

  // Не позволять переносить слова в заголовках
  show heading: set text(hyphenate: false);

  // 8.4 Структурным элементам «Титульный лист», «Задание на курсовой проект (курсовую работу)», «Реферат», «Оглавление», «Введение», «Заключение», «Список использованных источников», «Приложение» номера не присваиваются.
  let unnumbered-titles = (
    [Титульный лист],
    [Задание на курсовой проект],
    [Задание на курсовую работу],
    [Реферат],
    // [Оглавление],
    [Введение],
    [Заключение],
    [Список использованных источников],
    // [Приложение],

    [Тытульны ліст],
    [Заданне да курсавога праекту],
    [Заданне да курсавой працы],
    [Рэферат],
    // [Змест],
    [Уводзіны],
    [Заключэнне],
    [Спіс выкарыстаных крыніц],
    // [Прыкладанне],
  )

  let unnumbered = unnumbered-titles
    .map(b => heading.where(body: b))
    .reduce((a, b) => a.or(b))

  show unnumbered: set heading(numbering: none)
  show unnumbered: it => {h(1fr);it.body;h(1fr)}
  // TODO: проверить, действительно ли нужно убирать такие заголовки из содержания (`outlined: false`)


  // отступы
  let before  = (spacing-gost_any-h1, spacing-gost_any-h2, spacing-gost_any-h3, spacing-gost_any-h4)
  let after   = (spacing-gost_h1-any, spacing-gost_h2-any, spacing-gost_h3-any, spacing-gost_h4-any)
  let between = (spacing-gost_h1-h2, spacing-gost_h2-h3, spacing-gost_h3-h4) // between.at(L - 2) для заголовка уровня L

  let prev-heading = state("belstu-gost_prev-heading", none)

  // объявлять ПОСЛЕ остальных show heading (выше по коду),
  // чтобы этот блок оборачивал результат остальных правил
  show heading: it => context {
    let L = calc.min(it.level, 4)
    let p = prev-heading.get()
    let below = after.at(L - 1) + paragraph-spacing
    if p != none and p == L - 1 {
      // Соседние заголовки (8.3.3: раздел и подраздел – 12 пт, подраздел и пункт – 6 пт).
      // Typst не складывает отступ снизу у предыдущего блока и сверху у следующего, а берёт больший,
      // поэтому отступ после предыдущего заголовка (18 или 12 пт) перекрыл бы меньший интервал
      // между заголовками. Лишнее убирается отрицательным отступом.
      let prev-below = after.at(L - 2) + paragraph-spacing
      v(between.at(L - 2) + paragraph-spacing - prev-below)
      block(above: 0pt, below: below, sticky: true, it)
    } else {
      block(above: before.at(L - 1) + paragraph-spacing, below: below, sticky: true, it)
    }
    prev-heading.update(L)
  }

  // любой не-заголовок означает, что заголовок уже не «предыдущий»
  show par:    it => { prev-heading.update(none); it }
  show figure: it => { prev-heading.update(none); it }
  show list:   it => { prev-heading.update(none); it }
  show enum:   it => { prev-heading.update(none); it }
  show raw.where(block: true): it => { prev-heading.update(none); it }
  show math.equation.where(block: true): it => { prev-heading.update(none); it }


  //---------- Изображения (figure) ----------//

  // Сброс счётчиков для figure и
  // перенос на новую страницу
  // у заголовков первого уровня. Это должно
  // находится после содержания, чтобы
  // само содержание не оставляло за собой пустую страницу
  show heading.where(level: 1): it => {
    counter(figure.where(kind: table)).update(0);
    counter(figure.where(kind: raw)).update(0);
    counter(figure.where(kind: image)).update(0);
    counter(math.equation).update(0);
    if counter("belstu-gost_headings").get().at(0) != 0 {
      pagebreak();
    }
    it;
    counter("belstu-gost_headings").step()
  };

  // Подписи у figure в формате   Фигура 1 — «Описание»
  set figure(numbering: (..num) => numbering("1.1", counter(heading).get().first(), num.pos().first()));
  show figure.caption: it => /*align(center)*/[#it.supplement #it.counter.display(it.numbering) -- #it.body];

  // В подписях (caption) слова не переносятся: перенос строки только между словами
  show figure.caption: set text(hyphenate: false)
  show figure.caption: set text(caption-size)

  // 8.9.6 Иллюстрации отделяются от текста отступом 14 пт.
  // Плавающий рисунок (figure(placement: top/bottom/auto)) уходит наверх или вниз
  // страницы, а v() остались бы в тексте на его исходном месте пустым промежутком,
  // поэтому у плавающего рисунка отступы v() не добавляются: от текста его
  // отделяет отступ самого float (параметр clearance у place).
  show figure: it => if it.placement != none { it } else {v(spacing-gost_any-figure - 6pt);it;v(spacing-gost_figure-any - 6pt);};
  // TODO: избавиться от магических чисел

  //---------- Картинки ----------//

  // Замена стандартного «Рис.» на «Рисунок»
  show figure.where(kind: image): set figure(supplement: tr[Рисунок][Малюнак]);

  // Рисунок с белым фоном берётся в чёрную рамку
  let has-image(c) = {
    if type(c) != std.content { return false }
    if c.func() == image { return true }
    let f = c.fields()
    for k in ("children", "body", "child") {
      let v = f.at(k, default: none)
      if type(v) == array and v.any(has-image) { return true }
      if type(v) == std.content and has-image(v) { return true }
    }
    false
  }
  show figure.where(kind: image): it => if not figure-frame { it } else if has-image(it.body) {
    show image: im => block(stroke: 0.5pt + black, spacing: 0pt, im)
    it
  } else if it.placement != none { it } else {
    prev-heading.update(none)
    v(spacing-gost_any-figure - 6pt)
    align(center, block(breakable: false, {
      box(stroke: 0.5pt + black, inset: 6pt, it.body)
      v(it.gap, weak: true)
      it.caption
    }))
    v(spacing-gost_figure-any - 6pt)
  }


  //---------- Таблицы ----------//

  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: true)   // 8.11.8
  show figure.where(kind: table): set align(left)              // 8.11.4
  show figure.caption.where(kind: table): set par(
    first-line-indent: 0pt,
    justify: false,
  )

  show table: set text(12pt)                                   // 8.11.7
  show table: set par(first-line-indent: 0pt, justify: false)

  // Перестройка таблицы. Что должно получиться:
  // - таблица, у которой все столбцы auto, растягивается на всю ширину;
  // - если таблица разрывается между страницами, на старой странице под последней
  //   строкой линия не рисуется (таблица как бы продолжается дальше);
  // - на новой странице над повторённой шапкой пишется «Продолжение таблицы x.y»
  //   (только у таблицы внутри figure: номер x.y есть только у figure).
  //
  // Почему нельзя просто настроить линии (stroke) таблицы:
  // на месте разрыва Typst рисует внизу старой страницы линию, взятую из следующей
  // строки (её верхнюю границу) или из конца таблицы (нижнюю границу таблицы,
  // в том числе table.hline после последней строки). Убрать её настройками stroke нельзя.
  //
  // Поэтому таблица собирается заново, и горизонтальные линии рисуются по-другому:
  // - у ячеек тела таблицы горизонтальных границ нет совсем (только левая и правая);
  // - линию над строкой рисует сама ячейка внутри себя (функция top-rule);
  //   ячейка, перенесённая на новую страницу, уносит свою линию с собой,
  //   поэтому на старой странице под последней строкой линии нет;
  // - линию под последней строкой таблицы рисует table.footer(repeat: false):
  //   «подвал» таблицы нулевой высоты, который выводится один раз, в самом конце
  //   (обычный footer повторялся бы внизу каждой страницы).
  //
  // Таблица, у которой уже есть table.footer, не перестраивается: второй footer
  // Typst не разрешает. По этому же признаку пропускается и таблица, которую
  // шаблон уже перестроил (иначе правило show table применялось бы к ней бесконечно).
  let table-stroke = table-stroke-thickness + black

  // Является ли элемент таблицы c элементом вида f.
  // Пример: is-elem(c, table.header) — истина, если c это table.header(...).
  // c.func() возвращает функцию, которой элемент создан (table.cell, table.header,
  // table.hline …), её и сравниваем.
  let is-elem(c, f) = c.func() == f

  // Рисует над содержимым ячейки горизонтальную линию по её верхней границе.
  // place() не занимает места; сдвиг на -table-cell-inset выносит линию из отступа
  // ячейки на её границу, а длина 100% + 2·отступ дотягивает линию до левой и правой границ.
  let top-rule(body) = {
    place(top + left, dx: -table-cell-inset, dy: -table-cell-inset,
      line(length: 100% + 2 * table-cell-inset, stroke: table-stroke))
    body
  }

  // Выравнивание в таблице (требование руководителя):
  // в шапке всё по центру; в теле числа по центру, текст по левому краю.
  // По вертикали — по верху, как у таблиц Typst по умолчанию.
  // Выравнивание, заданное у ячейки вручную (table.cell(align: ...)), сохраняется.
  // Если выравнивание задано для всей таблицы (table(align: ...)), ячейки тела
  // не выравниваются шаблоном; шапка всё равно по центру.

  // Весь текст из содержимого ячейки одной строкой: [Сталь #emph[45]] → "Сталь 45".
  // Содержимое Typst — дерево элементов: у текста есть поле text, у последовательности
  // элементов — children, у элементов-обёрток (emph, box, strong …) — body.
  // Формула ($x_1$, $alpha$) даёт пустую строку, т. е. считается числом.
  // Содержимое, которое вычисляется только при вёрстке (context, например «минус»
  // из style-number), тоже даёт пустую строку.
  let cell-text(c) = {
    if type(c) == str { c }
    else if c.func() == math.equation { "" }
    else if c.has("text") { cell-text(c.text) }
    else if c.has("children") { c.children.map(cell-text).sum(default: "") }
    else if c.has("body") { cell-text(c.body) }
    else { "" }
  }
  // Ячейка считается числом, если в её тексте нет ни одной буквы:
  // «0,65», «–18», «1,5–2,0», «» (пустая), «–» (прочерк) — числа; «Сталь 45», «20 °С» — текст
  let is-number(body) = cell-text(body).match(regex("\p{L}")) == none

  // Ячейка шапки: по центру, если выравнивание не задано вручную.
  let header-cell(c) = {
    if is-elem(c, table.hline) or is-elem(c, table.vline) { return c }
    let f = if is-elem(c, table.cell) { c.fields() } else { (body: c) }
    let body = f.remove("body")
    if "align" not in f { f.insert("align", center) }
    table.cell(..f, body)
  }

  // Ячейка тела таблицы: только боковые границы + линия сверху внутри ячейки (top-rule);
  // число по центру, текст по левому краю, если выравнивание не задано вручную.
  // Ячейка может быть записана просто как [текст] или как table.cell(...) со своими
  // параметрами (colspan, rowspan, align …) — параметры сохраняются.
  // Линии table.hline / table.vline, заданные вручную, остаются как есть.
  // auto-align: false — у таблицы задан свой align, ячейки тела не выравниваются
  let body-cell(c, auto-align: true) = {
    if is-elem(c, table.hline) or is-elem(c, table.vline) { return c }
    let f = if is-elem(c, table.cell) { c.fields() } else { (body: c) }
    let body = f.remove("body")
    f.insert("stroke", (left: table-stroke, right: table-stroke))
    f.insert("inset", table-cell-inset)
    if auto-align and "align" not in f {
      f.insert("align", if is-number(body) { center } else { left })
    }
    table.cell(..f, top-rule(body))
  }

  // it  — исходная таблица;
  // fig — figure, внутри которой стоит таблица (для «Продолжение таблицы x.y»), или none.
  let rebuild-table(it, fig: none) = {
    let children = it.children
    if children.any(c => is-elem(c, table.footer)) { return it }

    // все параметры исходной таблицы, кроме ячеек — их перестраиваем ниже
    let f = it.fields()
    let _ = f.remove("children")
    let ncols = it.columns.len()
    if it.columns.all(c => c == auto) { f.insert("columns", (1fr,) * ncols) }

    // Ячейка во всю ширину, которая ставится первой строкой шапки. Шапка повторяется
    // на каждой странице, поэтому эта ячейка тоже. На первой странице таблицы она
    // пустая (нулевой высоты, без линий), на следующих в ней пишется
    // «Продолжение таблицы x.y». Страница сравнивается со страницей figure.
    let continuation = if fig != none {
      table.cell(colspan: ncols, stroke: none, inset: 0pt, align: left, context {
        let loc = fig.location()
        if loc.page() < here().page() {
          set text(caption-size)
          // номер x.y так же, как в подписи этой таблицы
          let num = numbering(fig.numbering, ..counter(figure.where(kind: table)).at(loc))
          block(inset: (bottom: spacing-gost_table-continuation))[#tr[Продолжение таблицы][Працяг табліцы] #num]
        }
      })
    }

    // шапка: добавляется ячейка «Продолжение», остальные ячейки — через header-cell;
    // тело: каждая ячейка перестраивается через body-cell
    let has-header = children.any(c => is-elem(c, table.header))
    let new-children = children.map(c => {
      if is-elem(c, table.header) {
        let hf = c.fields()
        let hc = hf.remove("children")
        table.header(..hf, ..if continuation != none { (continuation,) }, ..hc.map(header-cell))
      } else {
        // у таблицы без своего align поле align всё равно есть, но равно auto
        body-cell(c, auto-align: it.align == auto)
      }
    })
    // таблица без шапки: шапка из одной ячейки «Продолжение»
    if not has-header and continuation != none {
      new-children.insert(0, table.header(continuation))
    }

    // Линии для ячеек, у которых stroke не задан явно, — это ячейки шапки
    // (у ячеек тела stroke задан в body-cell). Шапка рисуется обычными линиями;
    // над строкой «Продолжение» (y = 0) линии нет — она стоит над таблицей.
    f.insert("stroke", (x, y) => (
      left: table-stroke, right: table-stroke,
      top: if y == 0 and continuation != none { none } else { table-stroke },
    ))
    f.insert("inset", table-cell-inset)
    // линия под последней строкой таблицы (см. объяснение выше)
    let closing = table.footer(repeat: false, table.cell(colspan: ncols, stroke: none, inset: 0pt,
      place(top + left, line(length: 100%, stroke: table-stroke))))
    table(..f, ..new-children, closing)
  }

  // Все таблицы перестраиваются; у таблицы без figure «Продолжения» нет.
  show table: rebuild-table
  // Таблица внутри figure перестраивается правилом, объявленным внутри figure:
  // так в rebuild-table попадает сама figure (для номера x.y). Внутреннее правило
  // срабатывает раньше общего, а общее потом пропускает уже перестроенную таблицу
  // (у неё есть footer).
  show figure.where(kind: table): fig => {
    show table: it => rebuild-table(it, fig: fig)
    fig
  }
  



  //---------- Листинги ----------//

  // Отключение подсветки синтаксиса
  set raw(theme: none);
  
  // [из какого-то файла] При использовании листингов по тексту записки необходимо оформлять их в рамке, использовать шрифт Courier New, размер – 12 пт
  show raw.where(block: true): set text(12pt, font: "Courier New");

  // Чёрная рамка вокруг кода
  show raw.where(block: true): it => {
    align(left)[
      #block(width: 100%, inset: 10pt, stroke: black)[
        #it;
      ];
    ];
  };

  // Возможность разрыва raw между страницами
  show figure.where(kind: raw): set block(breakable: true)


  //---------- Список использованных источников (библиография) ----------//

  // Заголовок задаётся обычным текстом по параметру lang, а не через tr:
  // tr вычисляется только при вёрстке, и тогда правило unnumbered (выше) не узнаёт
  // заголовок по тексту — он не центрируется и получает абзацный отступ.
  // С обычным текстом заголовок центрируется так же, как «Введение» и «Заключение».
  // TODO: сделать номральный стиль
  set bibliography(
    title: if lang == "be" [Спіс выкарыстаных крыніц] else [Список использованных источников],
    style: bibliography-style,
  )
  // 7.3.7: номер записи с абзацного отступа. Стиль ставит перед номером U+2063, здесь он
  // становится отступом; перенесённые строки записи начинаются от левого поля.
  show bibliography: it => {
    show "\u{2063}": h(paragraph-indent)
    it
  }


  //---------- Применение стилей ----------//
  
  let right-style_italize-latin(content) = if italize-latin { style-italze-latin(content); } else { content; }

  let right-style_fix-common-styling-issues(content) = if fix-common-styling-issues { style-fix-common-styling-issues(right-style_italize-latin(content), lang); } else { right-style_italize-latin(content); }

  right-style_fix-common-styling-issues(content);
}

//---------- Приложения ----------//

// 8.12.2 Каждое приложение должно начинаться с нового листа с
// указанием по центру вверху первого листа слова «ПРИЛОЖЕНИЕ»
// прописными буквами и иметь заголовок, который записывается ниже
// отдельной строкой строчными буквами (кроме первой прописной) с
// выравниванием по центру.
// Приложения обозначаются прописными буквами русского алфавита (за исключением Ё, З, Й, О, Ч, Ь, Ы, Ъ). Например, ПРИЛОЖЕНИЕ А.

// deprecated
#let show-appendices(additional-elements: ()) = {

  let appendix-symbols = "АБВГДЕЖИКЛМНПРСТУФХЦШЩЭЮЯ".clusters()
  let get-appendix-symbol(n) = {
    if n >= appendix-symbols.len() {
      panic("Too many appendicies")
    }
    appendix-symbols.at(n)
  }

  let appendix-counter = counter("gost-belstu_appendix")
  appendix-counter.step()
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  counter(figure.where(kind: raw)).update(0)

  // формулы в приложении нумеруются буквой приложения: (А.1)
  counter(math.equation).update(0)
  // именно show-set, иначе его перекрывает show-set из styles
  show math.equation: set math.equation(numbering: n => context {
    let appendix = appendix-counter.get().first()
    text(font: default-font-name)[(#get-appendix-symbol(appendix - 1).#n)]
  })

  // Подпись всегда под рисунком (8.9.7), в том числе когда в приложении один элемент.
  show figure: set block(breakable: true)
  set figure(numbering: n => context {
    let appendix = appendix-counter.get().first()
    [#get-appendix-symbol(appendix - 1).#n]
  })

  context {
    let appendix = appendix-counter.get().first()

    align(center)[
      #heading(
        level: 1,
        numbering: none,
        supplement: tr[Приложение][Дадатак],
        [#tr[ПРИЛОЖЕНИЕ][ДАДАТАК] #get-appendix-symbol(appendix - 1)],
      )
    ]
  }
  additional-elements.join()
}


// Вид скрытой «фигуры», на которую ссылаются @метка приложения. Сама она ничего не выводит.
#let appendix-kind = "gost-belstu_appendix"

// Все приложения одним вызовом (8.12). Каждый элемент items – одно приложение:
//
//   (label: <app-code>, title: [Исходный код программы], body: (figure(...), figure(...)))
//
// - label – метка для ссылок из текста: «в приложении @app-code[]» выводит «в приложении А»,
//   а @app-code – «приложение А». Буквы считаются сами, поэтому при добавлении приложения
//   ссылки в тексте не нужно править;
// - title – заголовок под «ПРИЛОЖЕНИЕ А», с прописной буквы, без точки (8.12.2);
// - body – содержимое: один элемент или массив элементов.
//
// Элемент items может быть и просто содержимым – тогда это приложение без метки и заголовка.
// TODO(следующая мажорная версия): title обязателен (8.12.2), убрать значение по умолчанию
// и приложения из одного содержимого без заголовка.
//
#let appendices(..items) = {
  let letters = "АБВГДЕЖИКЛМНПРСТУФХЦШЩЭЮЯ".clusters()
  let items = items.pos().map(it => if type(it) == dictionary { it } else { (body: it) })
  for it in items {
    for k in it.keys() {
      assert(k in ("label", "title", "body"),
        message: "appendices: неизвестное поле «" + k + "», допустимы label, title, body")
    }
  }
  assert(items.len() <= letters.len(),
    message: "appendices: приложений больше, чем букв (" + str(letters.len()) + ")")

  // у приложений с меткой проверяется, что на каждое есть ссылка (@метка) и что они
  // идут в порядке первых ссылок на них (8.12.1). Нарушение – ошибка компиляции.
  context {
    let labels = items.filter(it => "label" in it).map(it => it.label)
    // метки приложений в порядке первой ссылки на каждую
    let first = ()
    for r in query(ref) {
      if r.target in labels and r.target not in first { first.push(r.target) }
    }
    let missing = labels.filter(l => l not in first)
    assert(missing.len() == 0,
      message: "appendices: нет ссылок в тексте на " + missing.map(str).join(", ") + " (8.12.1)")
    assert(first == labels,
      message: "appendices: приложения должны идти в порядке первых ссылок на них (8.12.1): "
        + first.map(str).join(", "))
}

  show figure.where(kind: appendix-kind): none

  for (i, it) in items.enumerate() {
    let L = letters.at(i)
    let title = it.at("title", default: none)
    let body = it.at("body", default: none)
    if type(body) == array { body = body.join() }
    let word = tr[ПРИЛОЖЕНИЕ][ДАДАТАК]
    [
      // 8.12.2: с нового листа, «ПРИЛОЖЕНИЕ А» по центру, ниже отдельной строкой заголовок.
      // Своё оформление вместо правила заголовков первого уровня: две строки разного начертания.
      #show heading.where(level: 1): h => {
        pagebreak(weak: true)
        block(width: 100%, below: spacing-gost_h1-any + paragraph-spacing, align(center, {
          text(weight: "bold")[#word #L]
          // заголовок обычным начертанием, как в образце руководителя (стиль heading делает его полужирным)
          if title != none { linebreak(); text(weight: "regular", title) }
        }))
      }
      // рисунки, таблицы, листинги и формулы нумеруются буквой приложения: А.1, (А.1)
      #for k in (image, table, raw) { counter(figure.where(kind: k)).update(0) }
      #counter(math.equation).update(0)
      #set figure(numbering: n => L + "." + str(n))
      #show math.equation: set math.equation(numbering: n => text(font: default-font-name)[(#L.#n)])
      #show figure: set block(breakable: true)
      // в содержании: «ПРИЛОЖЕНИЕ А Заголовок» (7.3.3)
      #heading(level: 1, numbering: none, if title == none [#word #L] else [#word #L #title])
      #if "label" in it {
        let target = figure(kind: appendix-kind, supplement: tr[приложение][дадатак],
          numbering: _ => L, outlined: false, [])
        [#target#it.label]
      }
      #body
    ]
  }
}

//---------- Отладка ----------//

// Область-предупреждение для отладки: прямоугольник с рамкой, полупрозрачной заливкой и косыми
// полосками, в левом верхнем углу которого стоит подпись message. Подпись лежит на непрозрачной
// подложке, поэтому полоски и рамка её не перекрывают; если прямоугольник ниже подписи, подпись
// ставится сразу под ним. Сам по себе прямоугольник занимает место как обычный блок, поэтому поверх
// текста его рисуют через place, например:
//   place(dx: 10mm, dy: 50mm, debug-warning-area(width: 100mm, height: 20mm)[тут что-то не так])
// height – длина (не проценты): по ней решается, помещается ли подпись внутри.
#let debug-warning-area(message, width: 100%, height: 2em, color: red) = context {
  let pad = 2pt
  let step = 6pt
  let stripes = tiling(size: (step, step), line(start: (0pt, step), end: (step, 0pt), stroke: 0.75pt + color.transparentize(60%)))
  let label = box(fill: white, inset: pad, {
    set par(first-line-indent: 0pt, hanging-indent: 0pt, justify: false)
    text(8pt, fill: color, weight: "regular", style: "normal", hyphenate: false, message)
  })
  let label-height = measure(label).height
  let height = height.to-absolute()

  block(width: width, height: height, breakable: false, spacing: 0pt, {
    place(rect(width: 100%, height: 100%, stroke: none, fill: color.transparentize(85%)))
    place(rect(width: 100%, height: 100%, stroke: none, fill: stripes))
    place(rect(width: 100%, height: 100%, stroke: 1pt + color, fill: none))
    if label-height + 4 * pad <= height {
      place(top + left, dx: 2 * pad, dy: 2 * pad, label)
    } else {
      place(top + left, dy: height + pad, label)
    }
  })
}

// Текст содержимого без оформления (для подписей и metadata): «Введение», «3.5».
#let debug-plain-text(it) = {
  if it == none { "" }
  else if type(it) == str { it }
  else if type(it) != content { str(it) }
  else if it.has("text") { debug-plain-text(it.text) }
  else if it.has("children") { it.children.map(debug-plain-text).join() }
  else if it.has("body") { debug-plain-text(it.body) }
  else if it.func() == [ ].func() { " " }
  else { "" }
}

// Проверка заполнения страниц (для styles-debug).
//
// Абзац, рисунок (вместе с листингом или таблицей в нём), список и выносная формула оборачиваются в
// блок с метками (metadata) в начале и в конце. Метка в конце стоит внутри блока, поэтому остаётся на
// той странице, где элемент кончился (метка сразу после элемента уехала бы на следующую страницу
// вместе со следующим элементом). Обёртка вёрстку не меняет: интервалы у неё такие же, как у
// элемента. Плавающие рисунки (placement), а также код и таблицы вне figure не отмечаются.
#let belstu-gost_fill-mark-label = <belstu-gost_fill-mark>

// строка на языке документа (в отличие от tr, вызывать только внутри context)
#let belstu-gost_tr-str(ru, be) = if text.lang == "be" { be } else { ru }

// what(it) – описание элемента для подписи «дальше: ...», вычисляется в контексте метки
#let belstu-gost_fill-wrap(what, it, above: paragraph-spacing, below: paragraph-spacing) = block(breakable: true, above: above, below: below, {
  context [#metadata((edge: "start", what: what(it))) #belstu-gost_fill-mark-label]
  it
  [#metadata((edge: "end")) #belstu-gost_fill-mark-label]
})

// описание рисунка: «рисунок 3.5», «листинг 2.1», «таблица 1.3»
#let belstu-gost_figure-name(it) = {
  let t = belstu-gost_tr-str
  let name = if it.kind == image { t("рисунок", "малюнак") }
    else if it.kind == table { t("таблица", "табліца") }
    else if it.kind == raw { t("листинг", "лістынг") }
    else { lower(debug-plain-text(it.supplement)) }
  // номер в приложении собирается через context и в строку не превращается: тогда без номера
  let number = if it.numbering == none { "" } else {
    debug-plain-text(numbering(it.numbering, ..it.counter.at(it.location())))
  }
  if number == "" { name } else { name + " " + number }
}

// Вызывать внутри context на странице (в page.background или page.foreground).
// Что нарисовать на фоне текущей страницы: пустой низ (если есть) и metadata с тем же описанием,
// чтобы найти такие страницы без просмотра PDF:
//   typst query main.typ "<belstu-gost_page-fill>" --field value
// или по подписям в PDF:
//   pdftotext main.pdf - | grep -E "(заполнена|пустой низ)"
#let belstu-gost_page-fill-report() = {
  let page-number = here().page()
  let top = spacing-gost-page-margin-top
  let bottom = page.height - spacing-gost-page-margin-bottom
  let area-height = bottom - top
  let left = spacing-gost-page-margin-left
  let width = page.width - spacing-gost-page-margin-left - spacing-gost-page-margin-right

  // проверяются только разделы: страницы до первого заголовка 1-го уровня (титульный лист) и
  // страницы содержания пропускаются
  let h1-pages = query(heading.where(level: 1)).map(h => h.location().page())
  if h1-pages.len() == 0 or h1-pages.first() > page-number { return }
  if query(outline.entry).any(e => e.location().page() == page-number) { return }

  // элементы: начало и конец (страница, y); метки вложены друг в друга, как сами элементы
  let elements = ()
  let open = ()
  for m in query(belstu-gost_fill-mark-label) {
    let pos = m.location().position()
    if m.value.edge == "start" {
      open.push((page: pos.page, y: pos.y, what: m.value.what))
    } else if open.len() > 0 {
      let start = open.pop()
      elements.push((..start, end-page: pos.page, end-y: pos.y))
    }
  }

  if not elements.any(e => e.page <= page-number and e.end-page >= page-number) { return }

  let last-page = calc.max(..elements.map(e => e.end-page))
  let is-section-last = page-number == last-page or (page-number + 1) in h1-pages

  // на последней странице раздела – линия минимального заполнения (page-fill-last-min)
  if is-section-last {
    let y = top + area-height * page-fill-last-min
    place(line(stroke: 1pt + silver, start: (0%, y), end: (100%, y)))
    place(dy: y, text(8pt, fill: silver)[#calc.round(page-fill-last-min / 1%) %])
  }

  // элемент, начатый на этой странице или раньше и кончившийся дальше, занимает страницу до низа
  let is-full = elements.any(e => e.page <= page-number and e.end-page > page-number)
  if is-full { return }

  let end = calc.max(..elements.filter(e => e.end-page == page-number).map(e => e.end-y), top)
  let fill = (end - top) / area-height

  let t = belstu-gost_tr-str
  let percent(x) = str(calc.round(x * 100)) + " %"
  let empty-mm = str(calc.round((bottom - end).mm())) + " " + t("мм", "мм")

  let report(kind, message, target, next) = {
    place(dx: left, dy: end, debug-warning-area(width: width, height: target - end, message))
    [#metadata((
      page: page-number,
      page-number: counter(page).get().first(),
      kind: kind,
      fill: calc.round(fill, digits: 2),
      empty-mm: calc.round((bottom - end).mm(), digits: 1),
      next: next,
      message: message,
    )) <belstu-gost_page-fill>]
  }

  if is-section-last {
    let target = top + area-height * page-fill-last-min
    if end < target {
      report("section-last",
        t("последняя страница раздела заполнена на ", "апошняя старонка раздзела запоўнена на ") + percent(fill)
          + " (" + t("нужно не меньше ", "трэба не менш за ") + percent(page-fill-last-min / 100%) + ")",
        target, none)
    }
  } else if bottom - end > page-fill-max-empty {
    // первое, что стоит на следующей странице: заголовок или отмеченный элемент
    let candidates = (
      elements.filter(e => e.page == page-number + 1).map(e => (y: e.y, what: e.what))
      + query(heading).filter(h => h.location().page() == page-number + 1).map(h => (
        y: h.location().position().y,
        what: t("заголовок", "загаловак") + " «" + debug-plain-text(h.body) + "»",
      ))
    ).sorted(key: c => c.y)
    let next = if candidates.len() == 0 { none } else { candidates.first().what }
    report("empty-bottom",
      t("пустой низ ", "пусты ніз ") + empty-mm + " (" + t("заполнено ", "запоўнена ") + percent(fill) + ")"
        + if next != none { "; " + t("дальше: ", "далей: ") + next },
      bottom, next)
  }
}

#let belstu-gost_page-fill-check() = context belstu-gost_page-fill-report()

#let styles-debug(content, italize-latin: false, lang: "ru", fix-common-styling-issues: true, figure-frame: true) = {

  let thickness = 1pt

  let color-info = silver;
  let color-warn = yellow;
  let color-err = red;

  // show text: it => context {
  //   let size = measure(it);
  //   box(place(rect(stroke: blue, width: size.width, height: -size.height)))
  //   it;
  // };

  set page(
    background: [#{
      set text(8pt, fill: color-info)
      
      place(dx: spacing-gost-page-margin-left, dy: spacing-gost-page-margin-top)[#{
        rect(
          stroke: thickness + color-info,
          width: 100% - (spacing-gost-page-margin-left + spacing-gost-page-margin-right),
          height: 100% - (spacing-gost-page-margin-top + spacing-gost-page-margin-bottom),
        );
      }];

      // абзацный отступ
      let global-paragraph-indent = spacing-gost-page-margin-left + paragraph-indent;
      place()[#{
        line(
          stroke: thickness + color-info,
          start: (global-paragraph-indent, 0%),
          end: (global-paragraph-indent, 100%),
        );  
      }];
      place(dx: global-paragraph-indent)[
        абзацный отступ \
        #paragraph-indent.mm()mm
      ];

      // недозаполненные страницы
      belstu-gost_page-fill-check();

    }]
  );


  // зазор между концом предыдущего элемента и началом этого

  let dbg-prev = state("belstu-gost_elements-spacing-debug", none)

  let dbg-wrap(it) = block(breakable: true, spacing: paragraph-spacing, {
    context {
      let prev = dbg-prev.get()
      let cur = here().position()   // теперь это реальный верх элемента
      if prev != none and prev.page == cur.page {
        let gap = cur.y - prev.y
        if gap >= 0pt {
          place(
            dx: -cur.x + paragraph-indent + 2*thickness,
            dy: -gap,
            box(width: spacing-gost-page-margin-left, height: gap,
              stroke: (right: color-info + thickness), inset: (right: 3.5*thickness),
              align(horizon + right, text(8pt, fill: color-info, weight: "regular")[#calc.round(gap.pt(), digits: 1)pt])),
          )
        }
      }
    }
    it
    context dbg-prev.update(here().position())   // теперь это реальный низ элемента
  })

  show heading: dbg-wrap
  show figure: dbg-wrap
  show par: dbg-wrap


  // стандартные стили

  // метки для проверки заполнения страниц (belstu-gost_fill-wrap).
  // Абзацы, рисунки и формулы оборачиваются здесь, снаружи styles: эти правила срабатывают последними
  // и оборачивают сам элемент, а не отступы, которые добавляет к нему шаблон.
  show par: it => belstu-gost_fill-wrap(it => belstu-gost_tr-str("абзац", "абзац"), it)
  show figure: it => if it.placement != none { it } else { belstu-gost_fill-wrap(belstu-gost_figure-name, it) }
  show math.equation.where(block: true): it => belstu-gost_fill-wrap(it => belstu-gost_tr-str("формула", "формула"), it, above: spacing-gost_any-equation, below: spacing-gost_equation-any)

  // Списки шаблон рисует сам и исходный элемент не оставляет, поэтому их правило ставится внутрь
  // styles: оно срабатывает раньше правил шаблона.
  let list-marks(body) = {
    show list: it => belstu-gost_fill-wrap(it => belstu-gost_tr-str("список", "спіс"), it)
    show enum: it => belstu-gost_fill-wrap(it => belstu-gost_tr-str("список", "спіс"), it)
    body
  }

  styles(list-marks(content), italize-latin: italize-latin, lang: lang, fix-common-styling-issues: fix-common-styling-issues, figure-frame: figure-frame);
}



//---------- Стилизированное отображение ----------//

// числа (8.13)
//
// Точность (указывается что-то одно):
// - significant: число значащих цифр. По умолчанию 3, как для окончательных
//   результатов; для промежуточных расчетов стандарт требует не менее 4.
// - digits: число знаков после запятой.
// Хвостовые нули сохраняются (1.5 → 1,50), чтобы точность была выровнена.
// Целые числа (int) не округляются и выводятся без дробной части.
// При scientific: true точность относится к мантиссе: 1,23 · 10^5.
//
// - minus: "word" — «минус 5» (для текста), "sign" — «−5» (для формул,
//   таблиц и иллюстраций, где знак «минус» допускается).
// - unit: единица измерения, ставится через неразрывный пробел: «100 кВт».
//   Перед знаками над строкой (°, ′, ″) пробел не ставится: «20°», но «20 °С».
// - group-thousands: разбивать целую часть из 5 и более цифр на группы
//   по три неразрывным пробелом: 12 345.
// Число вместе с единицей помещается в box и не переносится.
#let style-number(
  number,
  significant: auto,
  digits: auto,
  scientific: false,
  minus: "word",
  unit: none,
  group-thousands: false,
) = {
  assert(minus in ("word", "sign"), message: "minus должен быть \"word\" или \"sign\"")
  assert(significant == auto or digits == auto, message: "укажите что-то одно: significant или digits")
  if digits != auto {
    assert(type(digits) == int and digits >= 0, message: "digits должно быть целым числом >= 0")
  }
  let significant = if significant == auto and digits == auto { 3 } else { significant }
  if significant != auto {
    assert(type(significant) == int and significant >= 1, message: "significant должно быть целым числом >= 1")
  }

  let nbsp = "\u{00A0}"

  // порядок числа a > 0: 1234 → 3, 0,05 → −2 (с поправкой на погрешность log)
  let exp10(a) = {
    let e = calc.floor(calc.log(a))
    if calc.pow(10.0, e + 1) <= a { e + 1 } else if calc.pow(10.0, e) > a { e - 1 } else { e }
  }

  // округляет a >= 0 до d знаков после запятой (d < 0 — до десятков, сотен…):
  // (целая часть, дробная часть с хвостовыми нулями)
  let fixed(a, d) = {
    if d <= 0 {
      let scale = calc.pow(10, -d)
      return (str(int(calc.round(a / scale)) * scale), "")
    }
    let scale = calc.pow(10, d)
    let scaled = int(calc.round(a * scale))
    let f = str(calc.rem(scaled, scale))
    (str(calc.quo(scaled, scale)), "0" * (d - f.len()) + f)
  }

  // округляет a >= 0 до n значащих цифр
  let sig-fixed(a, n) = {
    if a == 0 { return fixed(0.0, n - 1) }
    let e = exp10(a)
    let (i, f) = fixed(a, n - 1 - e)
    // округление могло добавить разряд: 9,996 → 10,00 вместо 10,0
    let v = float(if f == "" { i } else { i + "." + f })
    if exp10(v) > e { fixed(a, n - 2 - e) } else { (i, f) }
  }

  let group(s) = if not group-thousands or s.len() <= 4 { s } else {
    let parts = ()
    let i = s.len()
    while i > 0 {
      parts.insert(0, s.slice(calc.max(0, i - 3), i))
      i -= 3
    }
    parts.join(nbsp)
  }

  let join(i, f) = if f == "" { i } else { i + "," + f }

  let a = calc.abs(number)

  let (i, f, e) = if scientific {
    let decimals = if digits != auto { digits } else { significant - 1 }
    if a == 0 {
      (..fixed(0.0, decimals), none)
    } else {
      let e = exp10(a)
      let (i, f) = fixed(a / calc.pow(10.0, e), decimals)
      // округление мантиссы может дать 10,00 → 1,000 · 10^(e+1)
      if i == "10" {
        e += 1
        (i, f) = fixed(a / calc.pow(10.0, e), decimals)
      }
      (i, f, e)
    }
  } else if type(number) == int {
    (str(a), "", none)
  } else if digits != auto {
    (..fixed(a, digits), none)
  } else {
    (..sig-fixed(a, significant), none)
  }

  let is-zero = i.replace("0", "") == "" and f.replace("0", "") == ""
  let sign = if number >= 0 or is-zero { [] }
    else if minus == "word" { [#tr[минус][мінус]#nbsp] }
    else { sym.minus }

  let value = if e == none { join(group(i), f) } else {
    $#join(i, f) dot 10^#str(e).replace("-", "\u{2212}")$
  }

  let unit-part = if unit == none { [] } else {
    let unit-text = if type(unit) == str { unit } else if type(unit) == content and unit.has("text") { unit.text } else { none }
    if unit-text in ("°", "′", "″") { [#unit] } else { [#nbsp#unit] }
  }

  box[#sign#value#unit-part]
}

// deprecated
#let style-number-scientific(number, digits: 3) = style-number(number, digits: digits, scientific: true)


// отображение даты
#let style-date(date, month-as-number: true) = {
  // TODO: парсить date как строку и проверять существует ли такая дата
  if type(date) != datetime {
    panic("Тип переменной date должен быть datetime!");
  }
  if month-as-number {
    date.display("[day].[month].[year]");
  } else {
    str(date.day());
    " ";
           if date.month() ==  1 { tr([января],   [студзеня]);
    } else if date.month() ==  2 { tr([февраля],  [лютага]);
    } else if date.month() ==  3 { tr([марта],    [сакавіка]);
    } else if date.month() ==  4 { tr([апреля],   [красавіка]);
    } else if date.month() ==  5 { tr([мая],      [мая]);
    } else if date.month() ==  6 { tr([июня],     [чэрвеня]);
    } else if date.month() ==  7 { tr([июля],     [ліпеня]);
    } else if date.month() ==  8 { tr([августа],  [жніўня]);
    } else if date.month() ==  9 { tr([сентября], [верасня]);
    } else if date.month() == 10 { tr([октября],  [кастрычніка]);
    } else if date.month() == 11 { tr([ноября],   [лістапада]);
    } else if date.month() == 12 { tr([декабря],  [снежня]);
    }
    " ";
    str(date.year());
  }
}


//---------- Макеты страниц ----------//

// Титульная страница
#let simple-title-page-belstu(
  name: "Название предмета",
  student: [Иванов~И.~И.],
  teacher: [Иванов~И.~И.],
  faculty: [ФИТ],
  course: 1,
  group: 1,
  city: auto,
  year: auto) = page(numbering: none)[
    
  // Чтобы первая строка «Студент: ...» не улетала вправо
  #set par(first-line-indent: (amount: paragraph-indent, all: false));
  #align(center)[
    #tr[Учреждение образования][Установа адукацыі] \
    #tr["БЕЛОРУССКИЙ ГОСУДАРСТВЕННЫЙ\ ТЕХНОЛОГИЧЕСКИЙ УНИВЕРСИТЕТ"]["БЕЛАРУСКІ ДЗЯРЖАЎНЫ\ ТЭХНАЛАГІЧНЫ УНІВЕРСІТЭТ"]
  ]
  #v(4fr)
  #align(center)[
    *#name*
  ]
  #v(4fr)
  #align(right)[
    #align(right, block[
      #align(left)[
        #tr[Студент][Студэнт]: #student \
        #faculty #course #tr[курс][курс] #group #tr[группа][група] \
        #tr[Преподаватель][Выкладчык]: #teacher \
      ]
    ])
  ]
  #v(3fr)
  #align(center)[
    #if city == auto {tr[Минск][Мінск]} else {city}
    #if year == auto [
      #datetime.today().display("[year]")
    ] else [
      #year
    ]
  ]
];

// для обратной совместимости
#let simple-title-page-bstu = simple-title-page-belstu;


// Титульный лист пояснительной записки курсового проекта (работы)
//
//   #gost.title-page(
//     faculty: [Информационных технологий],
//     department: [Информационных систем и технологий],
//     specialty: [1-40 05 01 «Информационные системы и технологии»],
//     discipline: [Компьютерные языки разметки],
//     topic: [Веб-сайт журнального издания],
//     student: [И.~И.~Иванов], student-sex: "male", course: 1, group: 1,
//     teacher: [Е.~В.~Барковский], teacher-position: [старший преподаватель],
//   )
//
// Лист задания вкладывается после титульного листа отдельно, но входит в нумерацию
// (руководитель): титульный лист – страница 1, задание – страницы 2…(1 + task-pages),
// поэтому следующая за титульным листом страница (содержание) получает номер 2 + task-pages.
// Обычно задание занимает 2 страницы: содержание на странице 4.
#let course-title-page(
  faculty: [Информационных технологий],
  department: [Информационных систем и технологий],
  specialty: [[код специальности] «[название специальности]»],
  title: auto,       // по умолчанию «ПОЯСНИТЕЛЬНАЯ ЗАПИСКА КУРСОВОГО ПРОЕКТА»
  discipline: [Название дисциплины],
  topic: [Тема из листа задания],
  student: [И.~И.~Иванов],
  student-sex: "male", // "male" | "female"
  course: 1,
  group: 1,
  teacher: [И.~И.~Иванов],
  teacher-position: [],
  city: auto,
  year: auto,
  task-pages: 2,     // страниц в листе задания, который вкладывается после титульного листа
) = page(numbering: none)[
  // титульный лист + лист задания: следующая страница получает номер 2 + task-pages
  #counter(page).update(1 + task-pages)
  #set par(first-line-indent: 0pt, justify: false, leading: line-indent, spacing: line-indent)
  #set block(spacing: line-indent)
  #set align(left)

  // подпись под линией (10 пт, по центру)
  #let caption(body) = text(10pt, body)
  // поле с линией по нижнему краю ячейки (пустое — для подписи)
  #let filled(body) = grid.cell(stroke: (bottom: 0.5pt), inset: (bottom: 2pt), align(center, body))
  #let blank = filled([])
  // в styles жирный отключён (show strong), поэтому — через weight
  #let bold(body) = text(weight: "bold", body)

  #align(center)[
    #tr[МИНИСТЕРСТВО ОБРАЗОВАНИЯ РЕСПУБЛИКИ БЕЛАРУСЬ][МІНІСТЭРСТВА АДУКАЦЫІ РЭСПУБЛІКІ БЕЛАРУСЬ] \
    #tr[Учреждение образования «БЕЛОРУССКИЙ ГОСУДАРСТВЕННЫЙ \ ТЕХНОЛОГИЧЕСКИЙ УНИВЕРСИТЕТ»][Установа адукацыі «БЕЛАРУСКІ ДЗЯРЖАЎНЫ \ ТЭХНАЛАГІЧНЫ УНІВЕРСІТЭТ»]
  ]
  #v(12pt)

  #grid(
    columns: (38mm, 1fr),
    row-gutter: 0.35em,
    tr[Факультет][Факультэт], underline(faculty),
    tr[Кафедра][Кафедра], underline(department),
    tr[Специальность][Спецыяльнасць], underline(specialty),
  )

  #v(1fr)
  #align(center, bold(if title == auto {
    tr[ПОЯСНИТЕЛЬНАЯ ЗАПИСКА КУРСОВОГО ПРОЕКТА][ТЛУМАЧАЛЬНАЯ ЗАПІСКА КУРСАВОГА ПРАЕКТА]
  } else { title }))
  #v(1fr)

  #tr[по дисциплине][па дысцыпліне] «#discipline» \
  #tr[Тема][Тэма] «#topic»

  #v(2.6fr)

  #bold(tr[Исполнитель][Выканаўца])
  #grid(
    columns: (1fr, 35mm, 10mm, 50mm),
    row-gutter: 2pt,
    [
      #if student-sex == "male" { tr[студент][студэнт] } else if student-sex == "female" { tr[студентка][студэнтка] } else { panic("student-sex должен быть \"male\" или \"female\"") }
      #course #tr[курса][курса] #group #tr[группы][групы]
    ],
    blank, [], student,
    [], align(center, caption(tr[подпись, дата][подпіс, дата])), [], [],
  )

  #v(1fr)

  #bold(tr[Руководитель][Кіраўнік])
  #grid(
    columns: (65mm, 1fr, 35mm, 10mm, 50mm),
    row-gutter: 2pt,
    filled(teacher-position), [], blank, [], teacher,
    align(center, caption(tr[должность, учен. степень, ученое звание][пасада, вучоная ступень, вучонае званне])), [],
    align(center, caption(tr[подпись, дата][подпіс, дата])), [], [],
  )

  #v(1.8fr)

  #grid(
    columns: (auto, 5mm, 1fr, 5mm, 35mm),
    row-gutter: 0.6em,
    tr[Допущен(а) к защите][Допушчаны(-ая) да абароны], [], blank, [], blank,
    [], [], blank, [], blank,
    [], [], blank, [], blank,
    [], [], [], [], align(center, caption(tr[дата, подпись][дата, подпіс])),
  )

  #v(2fr)

  #grid(
    columns: (auto, 2mm, 1fr, 15mm),
    tr[Курсовой проект защищен с оценкой][Курсавы праект абаронены з адзнакай],
    [], blank, [],
  )

  #v(12pt)

  #grid(
    columns: (auto, 2mm, 35mm, 1fr, 25mm, 1fr, 45mm),
    row-gutter: 2pt,
    tr[Руководитель][Кіраўнік], [], blank, [], blank, [],
    filled(teacher),
    [], [], align(center, caption(tr[подпись][подпіс])), [],
    align(center, caption(tr[дата][дата])), [],
    align(center, caption(tr[инициалы и фамилия][ініцыялы і прозвішча])),
  )

  #v(2fr)
  #align(center)[
    #if city == auto { tr[Минск][Мінск] } else { city }
    #if year == auto { datetime.today().display("[year]") } else { year }
  ]
];





// шорткат:
// #block(width: 100%, height: 50%, below: 0fr)[
//   #set par(first-line-indent: 1.5cm);
//   #set text(14pt);
//   #align(right, block(width: 50%)[#align(left)[
//     Декану \
//     Факультета Информационных Технологий \
//     Иванову И. И. \
//     студента 4 курса 2 группы \
//     Иванова И. И.
//   ]])
//   #v(1cm);
//   #align(center)[Заявление]
//   #v(0.5cm);

//   Прошу разрешить отработать лабораторную работу по предмету «предмет» (преподаватель Иванов И. И.), пропущенную #gost.style-date(datetime(year: 2000, month: 01, day: 01)) без уважительной причины.

//   Документ об оплате ликвидации академической задолженности прилагаю или предоставляю
  
//   #h(-0.5cm); #gost.style-date(datetime.today()); #h(1fr); #underline(extent: 1cm)[#text(10pt, baseline: 10pt, fill: black)[#h(1cm)подпись#h(1cm)]]; #h(1cm);
// ]

#let document-application-for-lab-retake-item(lesson, teacher, dates, reason-document-name) = {
  if type(lesson) != str { panic("variable 'lesson' must be a string"); }
  if type(teacher) != str { panic("variable 'teacher' must be a string"); }
  if type(reason-document-name) != str and reason-document-name != none { panic("variable 'reason-document-name' must be a string or none"); }
  if dates.any(date => type(date) != datetime) { panic("variable 'dates' must be an array of datetimes"); }

  return (
    lesson: lesson,
    teacher: teacher,
    dates: dates,
    reason-document-name: reason-document-name,
  )
};

/// Генерирует заявление на отработку пропущенной лабораторной работы
/// 
/// - student-sex: Пол студента. Либо "male", либо "female"
/// - from-student (str): ФИО студента в родительном (нету кого? чего?) падеже. Например "Иванова И. И."
/// - of-faculty (str): Название факультета в родительном (нету кого? чего?) падеже. Например "факультета информационных технологий", "лесохозяйственного факультета"
/// - to-dean (str): ФИО декана в дательном (дать кому? чему?) падеже. Например: "Иванову И. И."
/// - course (int): Номер курса
/// - group (int): Номер группы
/// - application-date (datetime): Дата заявления (по умолчанию сегодняшняя дата)
/// - items (array): Список с информацией про пропуски. Можно сгенерировать с помощью функции `document-application-for-lab-retake-item`
/// - many-dates-means-many-applications (bool): если true, то если в item есть много дат, то не записывать в одно заявление все эти даты, а генерировать по одному заявлению на каждую дату (по умолчанию false)
/// - block-height (str): Высота блока (по умолчанию "50%")
/// 
/// -> content
#let document-application-for-lab-retake(student-sex, from-student, of-faculty, to-dean, course, group, items, application-date: auto, many-dates-means-many-applications: false, block-height: 50%) = page(numbering: none)[#{

  if many-dates-means-many-applications {
    let new-items = ();

    for item in items {
      for date in item.dates {
        new-items.push(document-application-for-lab-retake-item(item.lesson, item.teacher, (date,), item.reason-document-name));
      }
    }

    items = new-items;
  }

  for item in items {
    block(width: 100%, height: block-height, below: 0fr)[
      #set par(first-line-indent: 1.5cm);
      #set text(14pt);
      #align(right, block(width: 50%)[#align(left)[
        #tr[Декану][Дэкану] \
        #of-faculty \
        #to-dean \
        #if student-sex == "male" [#tr[студента][студэнта]] else if student-sex == "female" [#tr[студентки][студэнткі]] else {panic()}
        #course #tr[курса][курса] #group #tr[группы][групы] \
        #from-student
      ]])
      #v(1cm);
      #align(center)[#tr[Заявление][Заява]]
      #v(0.5cm);

      #tr[Прошу разрешить отработать][Прашу дазволіць адпрацаваць] #if item.dates.len() > 1 [#tr[лабораторные работы][лабараторныя работы]] else [#tr[лабораторную работу][лабараторную работу]] #tr[по предмету][па прадмеце] «#item.lesson» (#tr[преподаватель][выкладчык] #item.teacher), #if item.dates.len() > 1 [#tr[пропущенные][прапушчаныя]] else [#tr[пропущенную][прапушчаную]] #for date in item.dates { if item.dates.first() != date [, ]; style-date(date); } #if item.reason-document-name == none [
        #tr[без уважительной причины.][без паважлівай прычыны.]

        #tr[Документ об оплате ликвидации академической задолженности прилагаю или предоставляю][Дакумент аб аплаце ліквідацыі акадэмічнай запазычанасці дадаю або прадастаўлю]
      ] else [
        #tr[по уважительной причине.][па паважлівай прычыне.]

        #tr[Приложение][Дадатак]: #item.reason-document-name
      ]
      #v(0.5cm);

      #h(-0.5cm); #style-date(if application-date == auto {datetime.today()} else {application-date}); #h(1fr); #underline(extent: 1cm)[#text(10pt, baseline: 10pt, fill: black)[#h(1cm)#tr[подпись][подпіс]#h(1cm)]]; #h(1cm);
    ]
  }
}];



/*

# AGENTS.md

Guidelines for AI agents (and people) writing the explanatory note of a BSTU
course project or course paper with this Typst template.

Source: «Положение о курсовом проектировании» БГТУ 2024
(`fonts/Положение о КП БГТУ 2024.pdf`). Clause numbers below (8.6, 8.13 …)
refer to that document.

This guide is in English, but **the document itself must be written in Russian
or Belarusian** (8.2). Every quoted word below («минус», «где», «Таблица» …)
is the exact text to put in the document.

## Priorities

When requirements conflict, follow them in this order:

1. **The assignment** (задание на курсовой проект / курсовую работу) and the
   supervisor's instructions. If the assignment lists sections, calculations,
   drawings or a volume that differ from this guide, **do what the assignment
   says**.
2. The department's methodological guidelines (методические указания): the
   standard lets each department set the composition and structure of the work
   (7.1, 7.3.5, 7.4).
3. The standard (the PDF).
4. This guide.

## Document setup

```typst
#import "gost-belstu.typ" as gost
#show: it => gost.styles(it)              // Russian
// #show: it => gost.styles(it, lang: "be") // Belarusian
```

The template sets all page, font, spacing and numbering formatting. **Do not
override it in the document** with `set` rules, `#v()`, `#h()` or manual line
breaks, and do not number headings, figures, tables or formulas by hand.

Bold and italics in body text are removed, so do not rely on emphasis for
meaning.

## Structure (7.3)

Structural elements, in exactly this order:

1. Титульный лист — `gost.simple-title-page-belstu(...)`
2. Задание на курсовой проект / курсовую работу — inserted on paper, not in
   the file, but counted in page numbering: usually 2 pages
   (`course-title-page(task-pages: 2)`, supervisor)
3. Оглавление — `#outline()`; in a course project or course paper; the outline pages themselves carry no page number (supervisor), the template does this
4. Введение
5. Main part: numbered sections
6. Заключение
7. Список использованных источников
8. Приложения (if needed) — `gost.appendices(...)`

The text part (without appendices) should not exceed **30 pages** (7.4).

### Unnumbered headings (8.4)

Write these as ordinary level-1 headings with exactly this text:

| Russian | Belarusian |
|---|---|
| `= Введение` | `= Уводзіны` |
| `= Заключение` | `= Заключэнне` |
| `= Список использованных источников` | `= Спіс выкарыстаных крыніц` |
| `= Задание на курсовой проект` / `= Задание на курсовую работу` | `= Заданне да курсавога праекту` / `= Заданне да курсавой працы` |

Any other spelling (extra space, different case, a full stop) is numbered as a
regular section.

### What each element must contain

- **Введение** (7.3.4): state of the problem, relevance, goals and tasks.
- **Main part** (7.3.5): sections and subsections as set by the assignment and
  the department.
- **Заключение** (7.3.6): main conclusions, key technical characteristics and
  technical-economic indicators of the designed objects (power, energy
  consumption, cost…), recommendations for practical use.
- **Список использованных источников** (7.3.7): all sources, **in order of
  first citation in the text**, formatted per ГОСТ 7.1: number without a full
  stop, paragraph indent on the first line, wrapped lines from the left margin.

## Headings (8.3)

- `=` section, `==` subsection, `===` item (пункт). Every one of them must have
  a title. Sub-items (подпункты) have **no** title: write them as a paragraph.
- Sentence case: first letter capital, the rest lower case (except proper
  names and abbreviations).
- **No full stop at the end.** Two sentences in one heading are separated by a
  full stop.
- Keep titles short: hyphenation in headings is not allowed.
- Do not put two headings without text between them, except a section directly
  followed by its first subsection.

## Writing style (8.13, 7.5)

Write logically, concisely, in a scientific-technical register.

Not allowed in the text:

- colloquial phrases, jargon, professional slang;
- synonyms for the same concept: pick one term and keep it;
- foreign words when an equivalent Russian/Belarusian term exists;
- invented word forms;
- abbreviations other than those allowed by spelling rules, ГОСТ 7.12 /
  СТБ 7.12, or listed in the document's own list of abbreviations;
- abbreviated unit names without a number («несколько кВт» is wrong; write
  «несколько киловатт»);
- references forward to later sections (supervisor): do not «run ahead» with
  «метод описан в разделе 2, его реализация -- в разделе 3, проверка -- в
  разделе 4». Refer only to what the reader has already seen; the structure of
  the work is visible in the Оглавление.

Not allowed outside formulas, tables and figures:

- the minus sign before a negative value: write «минус» («от минус 18 до
  плюс 7 °С»);
- «Ø»: write «диаметр»;
- `>`, `<`, `=`, `≥`, `≤`, `≠`, `№`, `%` without a number next to them;
- `×` or `*` for multiplication in formulas and calculations: use `·`
  (`dot` in Typst math). `×` is allowed only when a formula is wrapped onto the
  next line at a multiplication;
- a standard's code without its registration number («по ГОСТ» is wrong,
  «по ГОСТ 2.301» is right). Do not add the year («ГОСТ 2.301-68» is wrong).
  Never break a document code from its number across lines: use `~`
  (non-breaking space), e.g. `ГОСТ~2.301`.

### Dashes (supervisor)

Use the en dash «–» (`--` in Typst markup) everywhere a dash is needed:

- between parts of a sentence: «теплообменник -- это аппарат»;
- in ranges: «1950--1960 гг.», «с.~28--30»;
- in «где» definitions, captions and notes: «$Q$ -- тепловой поток»,
  «Рисунок 1.1 -- Схема», «Примечание -- Текст»;
- in lists: the template draws the `–` markers itself.

The hyphen `-` is only for parts of one word: «кое-как», «U-образный»,
«технико-экономический». Do not use the em dash «—» (`---`) unless a rare case
of Russian spelling really requires it.

## Numbers and units (8.13)

Use `gost.style-number` for computed values in the text:

```typst
#gost.style-number(3.14159)                       // 3,14  (3 significant digits)
#gost.style-number(1.5, significant: 4)           // 1,500
#gost.style-number(-18, unit: [°С])               // минус 18 °С
#gost.style-number(-18, minus: "sign")            // −18   (tables, formulas)
#gost.style-number(1.5e5, scientific: true, unit: [Вт])  // 1,50 · 10⁵ Вт
```

- Decimal separator is a comma. Fractions are decimal (except inches).
- Intermediate results: **at least 4 significant digits**. Final results:
  **3 significant digits**. Integers and values from reference literature are
  not rounded.
- Keep the same precision within a section; keep trailing zeros («2,0»).
- Use SI units (ГОСТ 8.417). A non-SI result must be converted:
  «Qн = 8,57 Гкал/м3 = 35,88 МДж/м3».
- Keep one unit for a quantity throughout a section.
- Space between number and unit: «100 кВт», «80 %», «20 °С»; no space before a
  superscript sign: «20°». The number and the unit must never be split across
  lines (use `unit:` or `~`).
- Unit symbols are upright, without a full stop; products use `·`: «Н·м»,
  «Па·с». Do not mix symbols and names: «80 км/ч» or «80 километров в час»,
  never «80 км/час».
- In a list or range, write the unit once, after the last value:
  «1,5; 2,0; 3,0 м», «от минус 18 до плюс 7 °С».
- Numbers 1–9 without units are written in words («шесть гаек», «равно трем»);
  values with units and counts with units («5 шт.») are written in digits.

## Lists (8.6)

- A list follows a colon.
- Nesting levels give `–`, then `а)`, then `1)`. Within one level use the same
  marker (`-` or `+`), otherwise numbering restarts.
- Items start with a lower-case letter and end with «;», the last one with «.».
  An item that introduces a nested list ends with «:».

```typst
Теплообменники бывают:
- поверхностные:
  - трубчатые:
    - кожухотрубчатые;
    - двухтрубные;
  - пластинчатые;
- регенеративные.
```

## Citations (8.7)

- Every definition, formula, equation and reference value taken from a source
  needs a citation.
- Every technology (language, protocol, format, standard, library, framework,
  tool, platform) needs a citation **at its first mention** in the text,
  starting from the introduction (supervisor).
- Citation: source number in square brackets **at the end of the sentence,
  before the full stop** (supervisor), never in the middle next to the term:
  «…на языке C с браузерной частью на JavaScript, HTML и CSS [5–8].», not
  «…на языке C [5] с браузерной частью на JavaScript [6]…». Several sources of
  one sentence go together, in order of mention (`@a @b @c.` gives «[1–3].»).
  In a list item the citation goes before its «;» or «.». With a page, table or formula:
  «…по [8] с. 28», «…в справочнике [6] таблица 2.8», «…по [8] формула (19)».
- Use Typst citations (`@key`) with a `bibliography(...)`. Do not pass `style:`:
  `styles()` sets the template style (`bibliography-style`), which numbers
  entries without a full stop and starts each entry with the paragraph indent
  (7.3.7), like the sample in the regulation.
- When the text names a normative document by code (e.g. «ТКП 424»), no extra
  bracket citation is needed.

## Formulas (8.8)

Every calculation follows this sequence (8.8.5):

1. introduce the quantity with its symbol and unit and cite the source;
2. the formula in general form;
3. «где» and the explanation of each symbol, in the order the symbols appear
   in the formula, each with its unit (see «где» below);
4. the numeric value of every quantity, in formula order, each with its source;
5. the substitution and the final result with the unit.
   **No intermediate steps, cancellations or strike-throughs.**

```typst
Ориентировочная поверхность теплообмена $F_"ор"$, м#super[2], определяется
по [8] формула (19):

$ F_"ор" = Q / (K_"ор" dot Delta t_"ср"), $ <eq-area>

#gost.where(
  [$Q$ -- тепловой поток, Вт;],
  [$K_"ор"$ -- ориентировочное значение коэффициента теплопередачи, Вт/(м#super[2]·К);],
  [$Delta t_"ср"$ -- средняя разность температур, К.],
)

$Q = "1,50" dot 10^5$ Вт -- по заданию; $K_"ор" = 250$ Вт/(м#super[2]·К) -- по [6]
таблица 2.8; $Delta t_"ср" = 40$ К -- из второго раздела.

$ F_"ор" = ("1,50" dot 10^5) / (250 dot 40) = "15,0" "м"^2. $
```

### «где» (supervisor)

«где» **continues the sentence** that introduced the formula, so it is not a
new paragraph:

- the formula ends with a comma (`$ F = Q / K, $`), and «где» starts with a
  lower-case letter on the line after it, **without a paragraph indent** and
  **without a colon**;
- the first definition follows «где » on the same line;
- each next definition starts on a new line, indented by exactly the width of
  «где » (not by the paragraph indent); wrapped lines of a long definition keep
  the same indent;
- definitions are separated by «;», the last one ends with «.».

Always write it with `gost.where`, one argument per symbol: it adds «где» (or
«дзе») and the indents. Do not type «где» by hand, with `\` line breaks or
with `#par(first-line-indent: ...)`.

```typst
#gost.where(
  [$Q$ -- тепловой поток, Вт;],
  [$K$ -- коэффициент теплопередачи, Вт/(м#super[2]·К).],
)
```

### Latin variables in italic (8.8.6)

> Для однозначности восприятия символов в формулах все переменные,
> обозначенные буквами латинского алфавита, выделяются курсивом.

All Latin variables are italic, ordinary Latin text is not:

- write every variable in math mode, also in running text: `величина $x$`,
  `поток $Q$`; math typesets Latin letters in italic;
- write Latin words that are not variables (program, language and library
  names: Typst, Python, C, NumPy) as plain text, upright;
- do not use `_..._` for italics (the template removes it) and do not pass
  `italize-latin: true` to `gost.styles`: it makes all Latin text italic,
  names included.

### Other rules

- Cyrillic subscripts and units in math go in quotes: `F_"ор"`, `"м"^2`.
  The template sets indices to 9 pt (8.13) and subscripts in italic itself:
  do not add `text(...)` or `italic(...)` to them.
- **Decimal numbers inside math go in quotes**: `"1,50"`. Unquoted `1,50` is
  typeset as «1, 50» with a space after the comma.
- Use symbols from the relevant standards, otherwise those accepted in the
  field.
- Wrap a long formula only at an operation sign and repeat the sign at the
  start of the next line (`×` for multiplication).
- Refer to formulas by number: «…по формуле (2.8)…», «…зависимость (А.6)…».
  Write the word yourself and add `[]`: `по формуле @eq-area[]` gives
  «по формуле (1.1)». Plain `@eq-area` gives «Уравнение (1.1)», which is
  wrong.
- Calculations in SI only (8.8.1).

### Notes (8.8.8–8.8.10)

Placed right after the text, figure or inside the table they refer to,
12 pt, with a paragraph indent:

- one note: «Примечание – Текст примечания.» (not numbered);
- several: «Примечания» then «1 …», «2 …» on separate lines, numbers without a
  dot.

## Figures (8.9, 8.10)

```typst
Схема прибора приведена на рисунке @fig-scheme[]. // reference BEFORE the figure

#figure(
  image("scheme.png"),
  caption: [Монтажная схема прибора],
) <fig-scheme>
```

- Place a figure right after the first reference to it, or on the next page.
  Every figure must be referenced: «в соответствии с рисунком 3.1». Write the
  word in the right case yourself and add `[]`: `рисунком @fig-scheme[]`.
- Caption: write only the title («Монтажная схема прибора»), capital first
  letter, **no full stop**.
- Legend (подрисуночный текст) goes above the caption: «1 – блок А; 2 – блок Б».
- Every figure is framed in a thin black line (supervisor: pictures on a white
  background are framed). The template does it: each `image` inside a figure
  gets its own frame (subfigures «а», «б» each have one, their labels stay
  outside), a figure without images (e.g. a directory tree typed as text) is
  framed as a whole with a small margin. Do not draw frames yourself. Turn it
  off with `gost.styles(it, figure-frame: false)`.
- In your images: labels are 12 pt; position and curve labels are italic
  digits.
- Charts: each curve is labelled with a digit, not with colours or markers.
  Scale numbers sit outside the plot area and horizontally. Axis labels as
  symbols are horizontal; as names they run parallel to the axis. Axes without
  scales end with arrows.

## Tables (8.11)

```typst
Результаты приведены в таблице @tab-kpd[].

#figure(
  table(
    columns: 3,
    table.header[Частота вращения, мин#super[–1]][Крутящий момент, Н·мм][КПД],
    [480], [20], [0,65],
  ),
  caption: [Значения КПД червячного зацепления],
) <tab-kpd>
```

- Place a table right after the first reference to it or on the next page.
  Every table must be referenced: «по данным, приведенным в таблице 3.1»
  (`в таблице @tab-kpd[]`).
- Caption: write only the title, capital first letter, **no full stop**.
- Column and row headings: capital first letter, **singular**, no full stop.
  Sub-headings are lower case if they continue the heading's sentence.
- No «№ п/п» column. Units go in the heading after a comma:
  «Установленная мощность, кВт».
- Use `table.header` for the header row; no diagonal lines in the header.
- Alignment (supervisor): the header is centred; in the body numbers are
  centred and text is left-aligned. The template does this itself: a cell
  without letters (a number, a dash, a formula) is centred, any other cell is
  left-aligned. **Do not set `align`** on the table (`table(align: ...)`
  switches the automatic alignment of the body off) or on cells
  (`table.cell(align: ...)` overrides it for that cell). Write units in the
  header, not in the cells: «20 °С» in a cell has letters and is left-aligned.
- A long table may break across pages. Then on the old page no line is drawn
  under the last row, and on the new page «Продолжение таблицы x.y» is written
  above the repeated header (supervisor). The template does this itself, but
  only if the table is **inside a `figure`** (a bare table has no number) and
  has **no `table.footer`** of its own (a table with a footer is left as is).
  Do not draw lines or write «Продолжение таблицы» by hand.

## Listings (supervisor)

````typst
Функция расчета приведена на листинге @lst-area[].

#figure(
  ```c
  double area(double q, double k, double dt) {
      return q / (k * dt);
  }
  ```,
  caption: [Функция расчета поверхности теплообмена],
) <lst-area>
````

- Every listing, **even a very small one**, is wrapped in `figure` with a
  `caption`. Never put a bare code block in the text.
- A listing **must not be split between pages**. The template does not
  guarantee this, so check the PDF: if a listing is split, move text so that
  the listing starts on a new page. A listing that does not fit on one page
  goes to an appendix.
- Reference the listing before it, like a figure: `на листинге @lst-area[]`.

## Section endings

A section (and a subsection) must not end with a list, a figure, a table or a
listing: end it with text, for example a sentence that sums up the list or the
data in the table.

## Page fill (supervisor)

Each section (level-1 heading) starts on a new page. Check the compiled PDF:

- the **last page of a section is filled at least 25 %**;
- **no other page of a section has empty space at the bottom**. Empty space
  usually appears when a figure, table or listing does not fit and moves to
  the next page. Fix it by reordering text around the object (keeping the
  reference before it) or by moving the figure to an appendix.

## Appendices (7.3.8, 8.12)

```typst
#gost.appendices(
  (label: <app-code>, title: [Исходный код программы],
   body: figure(raw(read("main.c"), lang: "c", block: true), caption: [Главная функция программы])),
  (label: <app-ui>, title: [Экранные формы], body: (
    figure(image("login.png"), caption: [Страница входа]),
    figure(image("tools.png"), caption: [Страница «Инструменты»]),
  )),
)
```

- One call for all appendices; each item is one appendix: `label`, `title`,
  `body` (one element or an array).
- Every appendix has a title (8.12.2): it is printed under «ПРИЛОЖЕНИЕ А» in
  regular weight and goes to the outline as «ПРИЛОЖЕНИЕ А Title». Sentence
  case, no full stop.
- Refer to appendices only by label, never by a hand-written letter:
  `в приложении @app-code[]` gives «в приложении А», `@app-code` gives
  «приложение А». Letters follow the order of the items.
- Every appendix must be referenced in the text, and appendices go in order of
  their first reference (8.12.1). `appendices` checks both for labelled items
  and stops compilation otherwise (`check-order: false` turns it off).
- Write references in full, not in parentheses: «Листинг представлен в
  приложении @app-code[]», not «(приложение А, листинг А.1)» (supervisor).
- Each listing is its own appendix, not «Листинг Д.1, Д.2» in one appendix
  (supervisor). Figures on one topic may share an appendix.
- Captions are always below the figure, also in a one-element appendix (8.9.7).
- `show-appendices` (one appendix per call, title passed by hand) is
  deprecated; do not use it in new reports.

## Checklist before finishing

- [ ] Everything the assignment requires is present.
- [ ] All structural elements present, in order, with the exact heading text.
- [ ] The Оглавление follows the title page and the assignment: with a
      2-page assignment it is on page 4 (`task-pages` of `course-title-page`).
- [ ] No full stops at the end of headings and captions.
- [ ] Every figure, table, appendix and source is referenced in the text;
      references come before the object.
- [ ] Every borrowed formula, value and definition has a «[n]» citation.
- [ ] Every technology has a citation at its first mention.
- [ ] Every citation stands at the end of its sentence, right before the full stop.
- [ ] Every formula is followed by «где» and a symbol list (unless the symbols
      were already explained), written with `gost.where`.
- [ ] Latin variables are in math mode (italic); Latin names are plain text.
- [ ] Dashes are en dashes (`--`); hyphens only inside words.
- [ ] Every listing is in a `figure` with a caption and is not split between
      pages.
- [ ] The last page of every section is at least 25 % full; no other page of a
      section ends with empty space.
- [ ] No section or subsection ends with a list, figure, table or listing.
- [ ] No references forward to later sections.
- [ ] Every table is in a `figure` and has no `table.footer`.
- [ ] No minus sign, «Ø», bare `%`/`№`/`<`/`>` in running text.
- [ ] Units in SI, number and unit not split, one unit per quantity per section.
- [ ] Final results with 3 significant digits, intermediate with ≥ 4.
- [ ] Lists follow a colon, items end with «;» and the last with «.».
- [ ] Text part ≤ 30 pages.
- [ ] The document compiles without warnings.


*/