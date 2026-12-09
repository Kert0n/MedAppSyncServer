#let config = yaml("../../term-paper.yaml")

#let project = config.project
#let student = config.student
#let supervisor = config.supervisor
#let approver = config.approver
#let organization = config.organization

#let doc-year = config.at("year", default: datetime.today().year())
#let doc-mode = sys.inputs.at("mode", default: "full")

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

#let paragraph(body) = {
  body
}

#let document-annotation(id) = if id == "tz" [
  Техническое задание — основной документ, устанавливающий набор требований и порядок создания программного продукта, в соответствии с которым выполняются разработка, тестирование и приёмка программы.

  Настоящее Техническое задание на разработку программы «#project-name()» содержит следующие разделы: «Введение», «Основания для разработки», «Назначение разработки», «Требования к программе», «Требования к программной документации», «Технико-экономические показатели», «Стадии и этапы разработки», «Порядок контроля и приёмки», список использованной литературы и приложения [7].

  В разделе «Введение» указаны наименование и краткая характеристика области применения программы.

  В разделе «Основания для разработки» указаны документы, на основании которых ведётся разработка, и наименование темы разработки.

  В разделе «Назначение разработки» указаны функциональное и эксплуатационное назначение программного продукта.

  Раздел «Требования к программе» содержит требования к функциональным характеристикам, надёжности, условиям эксплуатации, составу и параметрам технических средств, информационной и программной совместимости, защите информации, маркировке и упаковке, транспортированию и хранению, а также специальные требования.

  Раздел «Требования к программной документации» определяет предварительный состав программной документации и специальные требования к ней.

  Раздел «Технико-экономические показатели» описывает предполагаемую потребность, целевую аудиторию и преимущества разработки по сравнению с аналогами.

  Раздел «Стадии и этапы разработки» содержит перечень стадий, этапов, содержания и сроков выполнения работ.

  Раздел «Порядок контроля и приёмки» устанавливает виды испытаний и общие требования к приёмке работы.

  Настоящий документ разработан в соответствии с требованиями:
  1. ГОСТ 19.101-77 [1]: Виды программ и программных документов.
  2. ГОСТ 19.102-77 [2]: Стадии разработки.
  3. ГОСТ 19.103-77 [3]: Обозначения программ и программных документов.
  4. ГОСТ 19.104-78 [4]: Основные надписи.
  5. ГОСТ 19.105-78 [5]: Общие требования к программным документам.
  6. ГОСТ 19.106-78 [6]: Требования к программным документам, выполненным печатным способом.
  7. ГОСТ 19.201-78 [7]: Техническое задание. Требования к содержанию и оформлению.

  Изменения к настоящему техническому заданию оформляются согласно ГОСТ 19.603-78 [12] и ГОСТ 19.604-78 [13].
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
          align: center,
          [Инв. № подл.], [Подп. и дата], [Взам. инв. №], [Инв. № дубл.], [Подп. и дата],
        ),
      ),
    )
  }

  let approval-page = {
    let top-banner = [
      #set par(spacing: 0.45em, first-line-indent: 0pt)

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
        СОГЛАСОВАНО

        #supervisor.position
      ],
      [
        УТВЕРЖДАЮ

        #approver.position
      ],

      box[
        #un(13) #supervisor.name

        «#un(3)» #un(13) #doc-year г.
      ],
      [
        #un(13) #approver.name

        «#un(3)» #un(13) #doc-year г.
      ],
    )

    let center-banner = [
      #set text(size: 14pt, weight: "bold")
      #set par(spacing: 1.8em, first-line-indent: 0pt)

      #par(spacing: 0.65em, project.name)

      #doc-title

      ЛИСТ УТВЕРЖДЕНИЯ

      #approval-page-code
    ]

    let student-info = align(right)[
      #set par(spacing: 0.9em, first-line-indent: 0pt)

      Исполнитель:

      студент группы #student.group

      #un(13) / #student.name /

      «#un(3)» #un(15) #doc-year г.
    ]

    let bottom-banner = [
      #set text(weight: "bold")
      #organization.city #doc-year
    ]

    page(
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
      #set par(spacing: 1.5em, first-line-indent: 0pt)

      УТВЕРЖДЁН

      #approval-page-code
    ]

    let center-banner = [
      #set text(size: 14pt, weight: "bold")
      #set par(spacing: 1.8em, first-line-indent: 0pt)

      #par(spacing: 0.65em, project.name)

      #doc-title

      #doc-code

      Листов #context { counter(page).final().at(0) }
    ]

    let bottom-banner = [
      #set text(weight: "bold")
      #organization.city #doc-year
    ]

    page(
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
      #set par(spacing: 2em, first-line-indent: 0pt)
      ЛИСТ РЕГИСТРАЦИИ ИЗМЕНЕНИЙ
    ]

    let changes-table = figure(
      table(
        columns: (10mm,) + (15mm,) * 4 + (20mm,) * 2 + (auto,) + (auto,) * 2,
        rows: (auto,) * 3 + (9.5mm,) * 21,

        table.cell(colspan: 10, align: horizon, [Лист регистрации изменений]),
        table.cell(colspan: 5, align: horizon, [Номера листов (страниц)]),
        table.cell(rowspan: 2, align: horizon, [Всего листов (страниц в докум.)]),
        table.cell(rowspan: 2, align: horizon, [№ документа]),
        table.cell(rowspan: 2, align: horizon, [Входящий № сопроводительного докум. и дата]),
        table.cell(rowspan: 2, align: horizon, [Подп.]),
        table.cell(rowspan: 2, align: horizon, [Дата]),
        table.cell(align: horizon, rotate(-90deg, reflow: true)[Изм.]),
        table.cell(align: horizon, rotate(-90deg, reflow: true)[Изменённых]),
        table.cell(align: horizon, rotate(-90deg, reflow: true)[Заменённых]),
        table.cell(align: horizon, rotate(-90deg, reflow: true)[Новых]),
        table.cell(align: horizon, rotate(-90deg, reflow: true)[Аннулированных]),
      ),
    )

    page(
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
      set text(weight: "bold")
      [СОДЕРЖАНИЕ]
    }

    outline(
      title: none,
      indent: 5mm,
    )
  }

  let normal-pages = {
    set page(
      margin: (top: 25mm, left: 20mm, right: 10mm, bottom: 47mm),
      header: [
        #set align(center)
        #set text(weight: "bold")
        #context counter(page).display()

        #doc-code
      ],
      footer: [
        #set text(size: 10pt)
        #table(
          columns: (2fr, 1fr, 1fr, 1fr, 1fr),
          align: center,
          rows: 7mm,

          [], [], [], [], [],
          [Изм.], [Лист], [№ докум.], [Подп.], [Дата],
          doc-code, [], [], [], [],
          [Инв. № подл.], [Подп. и дата], [Взам. инв. №], [Инв. № дубл.], [Подп. и дата],
        )
      ],
    )

    set par(
      first-line-indent: (amount: 2em, all: true),
      justify: true,
      spacing: 0.65em,
      leading: 0.65em,
    )

    set list(
      indent: 2em,
      spacing: 0.65em,
      marker: "—",
    )

    set enum(
      indent: 2em,
      spacing: 0.65em,
    )

    set heading(numbering: "1.")

    show heading.where(level: 1): h => {
      set align(center)
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt)

      pagebreak(weak: true)
      if h.numbering != none [
        #counter(heading).display(h.numbering) #h.body
      ] else [
        #h.body
      ]
    }

    show heading.where(level: 2): h => {
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt)

      v(0.5em)
      block(inset: (left: 1em), sticky: true)[#counter(heading).display() #h.body]
    }

    show heading.where(level: 3): h => {
      set text(weight: "bold", size: 12pt)
      set par(first-line-indent: 0pt)

      v(0.35em)
      block(inset: (left: 2em), sticky: true)[#counter(heading).display() #h.body]
    }

    pagebreak(weak: true)
    align(center, text(weight: "bold", size: 12pt, [АННОТАЦИЯ]))
    document-annotation(id)

    outline-block

    body
  }

  set text(
    lang: "ru",
    size: 12pt,
    font: "Times New Roman",
  )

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
