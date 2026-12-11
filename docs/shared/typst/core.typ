#let config = yaml("../../term-paper.yaml")

#let project = config.project
#let student = config.student
#let supervisor = config.supervisor
#let approver = config.approver
#let organization = config.organization

#let doc-year = config.at("year", default: datetime.today().year())
#let doc-mode = sys.inputs.at("mode", default: "full")
#let doc-font = sys.inputs.at("font", default: "Times New Roman")

#let project-name() = project.name
#let project-name-english() = project.english_name
#let project-short-name() = project.at("short_name", default: project.english_name)
#let project-summary() = project.summary
#let project-type() = project.type

#let document-title(id) = if id == "tz" {
  "Техническое задание"
} else if id == "pz" {
  "Пояснительная записка"
} else if id == "pmi" {
  "Программа и методика испытаний"
} else if id == "ro" {
  "Руководство оператора"
} else if id == "code" {
  "Текст программы"
} else {
  "Документ"
}

#let document-code(id) = if id == "tz" {
  "RU.17701729." + project.code + " ТЗ 01-1"
} else if id == "pz" {
  "RU.17701729." + project.code + " 81 01-1"
} else if id == "pmi" {
  "RU.17701729." + project.code + " 51 01-1"
} else if id == "ro" {
  "RU.17701729." + project.code + " 34 01-1"
} else if id == "code" {
  "RU.17701729." + project.code + " 12 01-1"
} else {
  "RU.17701729." + project.code
}

#let approval-code(id) = document-code(id) + "-ЛУ"

#let document-annotation(id) = if id == "tz" [
  Техническое задание — основной документ, устанавливающий набор требований и порядок создания программного продукта, в соответствии с которым выполняются разработка, тестирование и приёмка программы.

  Настоящее Техническое задание на разработку программы «#project-name()» содержит разделы: «Введение», «Основания для разработки», «Назначение разработки», «Требования к программе», «Требования к программной документации», «Технико-экономические показатели», «Стадии и этапы разработки», «Порядок контроля и приёмки», список использованной литературы и Приложение 1 [7].

  В первых трёх разделах указаны наименование и область применения программы, основания для разработки, а также функциональное и эксплуатационное назначение создаваемого программного продукта. Раздел «Требования к программе» устанавливает требования к функциональным характеристикам, надёжности, условиям эксплуатации, составу и параметрам технических средств, информационной и программной совместимости, защите информации, маркировке, упаковке, транспортированию, хранению и специальные требования.

  Заключительные разделы определяют предварительный состав программной документации и требования к ней, предполагаемую потребность, целевую аудиторию и преимущества по сравнению с аналогами, перечень стадий, этапов и сроков выполнения работ в 2026–2027 учебном году, а также виды испытаний и общие требования к приёмке.

  Настоящий документ разработан в соответствии с требованиями:
  1. ГОСТ 19.101-77 [1]: Виды программ и программных документов.
  2. ГОСТ 19.102-77 [2]: Стадии разработки.
  3. ГОСТ 19.103-77 [3]: Обозначения программ и программных документов.
  4. ГОСТ 19.104-78 [4]: Основные надписи.
  5. ГОСТ 19.105-78 [5]: Общие требования к программным документам.
  6. ГОСТ 19.106-78 [6]: Требования к программным документам, выполненным печатным способом.
  7. ГОСТ 19.201-78 [7]: Техническое задание. Требования к содержанию и оформлению.

  Изменения к настоящему техническому заданию оформляются согласно ГОСТ 19.603-78 [12] и ГОСТ 19.604-78 [13]. Перед прочтением документа рекомендуется ознакомиться с терминологией, приведённой в Приложении 1.
] else if id == "pz" [
  Настоящий программный документ представляет собой пояснительную записку к программному проекту «#project-name()» и содержит разделы: «Введение», «Назначение и область применения», «Технические характеристики», «Ожидаемые технико-экономические показатели», список использованной литературы и приложения.

  Документ разработан в соответствии с требованиями ГОСТ 19.101-77 [1] – ГОСТ 19.106-78 [6] и ГОСТ 19.404-79 [10]. Изменения оформляются согласно ГОСТ 19.603-78 [12] и ГОСТ 19.604-78 [13].
] else if id == "pmi" [
  Настоящий программный документ представляет собой программу и методику испытаний программы «#project-name()» и содержит разделы: «Объект испытаний», «Цель испытаний», «Требования к программе», «Требования к программной документации», «Средства и порядок испытаний», «Методы испытаний» и приложения.

  Документ разработан в соответствии с требованиями ГОСТ 19.101-77 [1] – ГОСТ 19.106-78 [6] и ГОСТ 19.301-79 [8]. Изменения оформляются согласно ГОСТ 19.603-78 [12] и ГОСТ 19.604-78 [13].
] else if id == "ro" [
  Настоящий программный документ представляет собой руководство оператора программы «#project-name()» и разработан в соответствии с требованиями ГОСТ 19.101-77 [1] – ГОСТ 19.106-78 [6] и ГОСТ 19.505-79 [11].
] else [
  Документ подготовлен в составе программной документации курсового проекта «#project-name()».
]

#let render-document(id, body) = {
  let un(n) = "_" * n
  let doc-code = document-code(id)
  let doc-title = document-title(id)
  let approval-page-code = approval-code(id)

  let storage-table = {
    set text(size: 10pt)
    set par(first-line-indent: 0pt, justify: false, leading: 0.45em, spacing: 0.45em)
    place(
      bottom + left,
      dx: 5mm,
      dy: -10mm,
      rotate(
        -90deg,
        reflow: true,
        table(
          columns: (25mm, 35mm, 25mm, 25mm, 35mm),
          rows: (5mm, 7mm),
          align: center + horizon,
          stroke: 0.5pt + black,
          inset: 2pt,
          [Инв. № подл.], [Подп. и дата], [Взам. инв. №], [Инв. № дубл.], [Подп. и дата],
        ),
      ),
    )
  }

  let approval-page = {
    let top-banner = [
      #set par(spacing: 0.45em, leading: 0.5em, first-line-indent: 0pt)

      #text(weight: "bold")[
        #organization.header_lines.join(linebreak())
      ]

      #v(0.8em)
      #organization.faculty \
      #organization.program
    ]

    let approve-table = grid(
      columns: (1fr, 1fr),
      inset: (x: 8mm, y: 3mm),
      align: center,

      [
        #set par(first-line-indent: 0pt, leading: 0.6em)
        СОГЛАСОВАНО

        #supervisor.position
      ],
      [
        #set par(first-line-indent: 0pt, leading: 0.6em)
        УТВЕРЖДАЮ

        #approver.position
      ],

      box[
        #set par(first-line-indent: 0pt, leading: 0.6em)
        #un(13) #supervisor.name

        «#un(3)» #un(13) #doc-year г.
      ],
      [
        #set par(first-line-indent: 0pt, leading: 0.6em)
        #un(13) #approver.name

        «#un(3)» #un(13) #doc-year г.
      ],
    )

    let center-banner = [
      #set text(size: 14pt, weight: "bold")
      #set par(spacing: 1.6em, leading: 0.65em, first-line-indent: 0pt)

      #par(spacing: 0.65em, upper(project.name))

      #doc-title

      ЛИСТ УТВЕРЖДЕНИЯ

      #approval-page-code
    ]

    let student-info = align(right)[
      #set par(spacing: 0.85em, leading: 0.6em, first-line-indent: 0pt)

      Исполнитель

      студент группы #student.group

      #un(13) / #student.name /

      «#un(3)» #un(15) #doc-year г.
    ]

    let bottom-banner = [
      #set text(weight: "bold")
      #organization.city #doc-year
    ]

    page(
      paper: "a4",
      header: none,
      footer: none,
      margin: (left: 20mm, right: 10mm, top: 20mm, bottom: 15mm),
      foreground: storage-table,
    )[
      #set align(center)
      #grid(
        columns: (1fr),
        row-gutter: 1fr,
        top-banner,
        approve-table,
        center-banner,
        student-info,
        bottom-banner,
      )
    ]

    counter(page).update(1)
  }

  let title-page = {
    let top-banner = [
      #set align(left)
      #set par(spacing: 1.5em, leading: 0.6em, first-line-indent: 0pt)

      УТВЕРЖДЕН

      #approval-page-code
    ]

    let center-banner = [
      #set text(size: 14pt, weight: "bold")
      #set par(spacing: 1.6em, leading: 0.65em, first-line-indent: 0pt)

      #par(spacing: 0.65em, upper(project.name))

      #doc-title

      #doc-code

      Листов #context { counter(page).final().at(0) }
    ]

    let bottom-banner = [
      #set text(weight: "bold")
      #organization.city #doc-year
    ]

    page(
      paper: "a4",
      header: none,
      footer: none,
      margin: (left: 20mm, right: 10mm, top: 20mm, bottom: 15mm),
      foreground: storage-table,
    )[
      #set align(center)
      #grid(
        columns: (1fr),
        row-gutter: 1fr,
        top-banner,
        center-banner,
        bottom-banner,
      )
    ]
  }

  let list-registration-changes = {
    let list-name = [
      #set text(size: 14pt, weight: "bold")
      #set par(spacing: 1.5em, first-line-indent: 0pt)
      ЛИСТ РЕГИСТРАЦИИ ИЗМЕНЕНИЙ
    ]

    let changes-table = {
      set text(size: 10pt)
      set par(first-line-indent: 0pt, justify: false, leading: 0.45em, spacing: 0.45em)
      table(
        columns: (10mm,) + (15mm,) * 4 + (20mm,) * 2 + (auto,) + (auto,) * 2,
        rows: (auto,) * 3 + (9.5mm,) * 21,
        stroke: 0.5pt + black,
        inset: 3pt,
        align: center + horizon,

        table.cell(colspan: 10, align: center + horizon, [Лист регистрации изменений]),
        table.cell(colspan: 5, align: center + horizon, [Номера листов (страниц)]),
        table.cell(rowspan: 2, align: center + horizon, [Всего листов (страниц в докум.)]),
        table.cell(rowspan: 2, align: center + horizon, [№ документа]),
        table.cell(rowspan: 2, align: center + horizon, [Входящий № сопроводительного докум. и дата]),
        table.cell(rowspan: 2, align: center + horizon, [Подп.]),
        table.cell(rowspan: 2, align: center + horizon, [Дата]),
        table.cell(align: center + horizon, rotate(-90deg, reflow: true)[Изм.]),
        table.cell(align: center + horizon, rotate(-90deg, reflow: true)[Изменённых]),
        table.cell(align: center + horizon, rotate(-90deg, reflow: true)[Заменённых]),
        table.cell(align: center + horizon, rotate(-90deg, reflow: true)[Новых]),
        table.cell(align: center + horizon, rotate(-90deg, reflow: true)[Аннулированных]),
      )
    }

    page(
      paper: "a4",
      header: none,
      footer: none,
      margin: (left: 20mm, right: 10mm, top: 20mm, bottom: 15mm),
    )[
      #set align(center)
      #grid(
        columns: (1fr),
        row-gutter: 1fr,
        list-name,
        changes-table,
      )
    ]
  }

  let outline-block = {
    pagebreak(weak: true)

    {
      set align(center)
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt)
      block(width: 100%, below: 0.9em)[СОДЕРЖАНИЕ]
    }

    {
      set par(first-line-indent: 0pt, justify: false, leading: 0.38em, spacing: 0.3em)
      outline(
        title: none,
        indent: 5mm,
        depth: 3,
      )
    }
  }

  let normal-pages = {
    set page(
      paper: "a4",
      margin: (top: 25mm, left: 20mm, right: 10mm, bottom: 47mm),
      header: [
        #set align(center)
        #set text(weight: "bold", size: 12pt)
        #set par(first-line-indent: 0pt, leading: 0.45em, spacing: 0.45em)
        #context counter(page).display() \ #doc-code
      ],
      footer: [
        #set text(size: 10pt)
        #set par(first-line-indent: 0pt, justify: false, leading: 0.45em, spacing: 0.45em)
        #table(
          columns: (2fr, 1fr, 1fr, 1fr, 1fr),
          align: center + horizon,
          rows: 7mm,
          stroke: 0.5pt + black,
          inset: 2pt,

          [], [], [], [], [],
          [Изм.], [Лист], [№ докум.], [Подп.], [Дата],
          doc-code, [], [], [], [],
          [Инв. № подл.], [Подп. и дата], [Взам. инв. №], [Инв. № дубл.], [Подп. и дата],
        )
      ],
    )

    set par(
      first-line-indent: (amount: 1.25cm, all: true),
      justify: true,
      leading: 0.95em,
      spacing: 0.95em,
    )

    // ГОСТ 19.105-78 / 2.105: перечисления начинаются с абзацного отступа 1,25 см,
    // последующие строки переносятся к левому полю страницы.
    show list: it => {
      for item in it.children {
        par[—\u{00A0}#item.body]
      }
    }

    show enum: it => {
      let start = if it.start == auto { 1 } else { it.start }
      for (i, item) in it.children.enumerate() {
        let num = if item.number != auto { item.number } else { start + i }
        par[#box[#num.]\u{00A0}#item.body]
      }
    }

    set heading(numbering: "1.")

    show heading.where(level: 1): h => {
      set align(center)
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt, justify: false, leading: 0.9em)

      pagebreak(weak: true)
      block(width: 100%, below: 1.2em, sticky: true)[
        #if h.numbering != none [
          #counter(heading).display(h.numbering) #h.body
        ] else [
          #h.body
        ]
      ]
    }

    show heading.where(level: 2): it => {
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt, justify: false, leading: 0.9em)

      block(width: 100%, above: 1.4em, below: 0.75em, sticky: true)[
        #h(1.25cm)#counter(heading).display() #it.body
      ]
    }

    show heading.where(level: 3): it => {
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt, justify: false, leading: 0.9em)

      block(width: 100%, above: 1.15em, below: 0.65em, sticky: true)[
        #h(1.25cm)#counter(heading).display() #it.body
      ]
    }

    show heading.where(level: 4): it => {
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt, justify: false, leading: 0.9em)

      block(width: 100%, above: 1em, below: 0.55em, sticky: true)[
        #h(1.25cm)#counter(heading).display() #it.body
      ]
    }

    show table: set par(first-line-indent: 0pt, justify: false, leading: 0.55em, spacing: 0.45em)
    show table: set text(size: 10.5pt)
    set table(stroke: 0.5pt + black, inset: (x: 5pt, y: 4.5pt))
    set table.cell(breakable: false)

    show figure.where(kind: table): set block(breakable: true)
    show figure.where(kind: table): set figure(supplement: [Таблица])
    show figure.where(kind: table): set figure.caption(position: top, separator: [ — ])
    show figure.caption.where(kind: table): it => {
      set align(left)
      set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
      block(width: 100%, above: 1em, below: 0.5em, sticky: true, it)
    }

    pagebreak(weak: true)
    {
      set align(center)
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt)
      block(width: 100%, below: 1.2em)[АННОТАЦИЯ]
    }
    document-annotation(id)

    outline-block

    body
  }

  set text(
    lang: "ru",
    size: 12pt,
    font: doc-font,
  )
  // ГОСТ 19.106-78: единая гарнитура шрифта по всему документу (без переключения на моноширинный)
  show raw: it => text(font: doc-font, it.text)

  if doc-mode == "title" {
    approval-page
    title-page
  } else if doc-mode == "body" {
    normal-pages
    list-registration-changes
  } else {
    approval-page
    title-page
    normal-pages
    list-registration-changes
  }
}

// Вспомогательный шаблон для не-ЕСПД документов к ЗТ (Промежуточный отчёт, Модель угроз)
#let render-hse-doc(title: "", subtitle: "", body) = {
  set page(
    paper: "a4",
    margin: (top: 20mm, bottom: 20mm, left: 25mm, right: 15mm),
    numbering: "1",
    number-align: right,
  )
  set text(lang: "ru", size: 12pt, font: doc-font)
  show raw: it => text(font: doc-font, it.text)
  set par(
    first-line-indent: (amount: 1.25cm, all: true),
    justify: true,
    leading: 0.85em,
    spacing: 0.85em,
  )

  show list: it => {
    for item in it.children {
      par[—\u{00A0}#item.body]
    }
  }

  show enum: it => {
    let start = if it.start == auto { 1 } else { it.start }
    for (i, item) in it.children.enumerate() {
      let num = if item.number != auto { item.number } else { start + i }
      par[#box[#num.]\u{00A0}#item.body]
    }
  }

  show table: set par(first-line-indent: 0pt, justify: false, leading: 0.5em, spacing: 0.4em)
  show table: set text(size: 10pt)
  set table(stroke: 0.5pt + black, inset: (x: 4.5pt, y: 4pt))
  set table.cell(breakable: false)
  show figure.where(kind: table): set block(breakable: true)

  show heading.where(level: 1): h => {
    set text(size: 13pt, weight: "bold")
    set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
    block(width: 100%, above: 1.2em, below: 0.65em, sticky: true)[#h.body]
  }
  show heading.where(level: 2): h => {
    set text(size: 12pt, weight: "bold")
    set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
    block(width: 100%, above: 1em, below: 0.55em, sticky: true)[#h.body]
  }
  show heading.where(level: 3): h => {
    set text(size: 12pt, weight: "bold")
    set par(first-line-indent: 0pt, justify: false, leading: 0.85em)
    block(width: 100%, above: 0.8em, below: 0.45em, sticky: true)[#h.body]
  }

  align(center)[
    #set par(first-line-indent: 0pt, justify: false, spacing: 0.45em, leading: 0.55em)
    #text(size: 11pt, weight: "bold")[
      НИУ ВШЭ · #organization.faculty · #organization.program
    ]
    #v(0.7em)
    #text(size: 14pt, weight: "bold")[#title]
    #if subtitle != "" [
      \ #v(0.2em) #text(size: 11.5pt, style: "italic")[#subtitle]
    ]
    #v(0.5em)
    #text(size: 10.5pt)[
      Проект: «#project.name» (#project-short-name()) \
      Исполнитель: #student.full_name (#student.group) · Руководитель: #supervisor.name · #doc-year
    ]
    #v(0.5em)
    #line(length: 100%, stroke: 0.6pt)
  ]

  body
}
