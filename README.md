# MedAppSyncServer

Серверная часть для приложения учёта лекарств (*Server Side for a Medication Tracking Application*).

Инициативный курсовой проект 2026–2027 (НИУ ВШЭ, ФКН, ОП «Программная инженерия»).

## Структура репозитория

- `docs/` — программная и проектная документация на базе Typst (архитектура единой конфигурации `term-paper.yaml` и общего ядра `shared/typst/core.typ` по мотивам `hse-coursework-docs`):
  - `docs/term-paper.yaml` — единые метаданные проекта, исполнителя и руководителей;
  - `docs/shared/typst/core.typ` — общий ГОСТ/ЕСПД-шаблон для ТЗ, ПЗ, ПМИ, РО и Текста программы, а также шаблон для документов ЗТ;
  - `docs/tz/` — исходники технического задания по ГОСТ 19.201-78 (`main.typ`, `body.typ`, `sections/*.typ`);
  - `docs/THREAT-MODEL.md` и `docs/threat-model/main.typ` — модель угроз и обоснование схемы защиты (STRIDE, 152-ФЗ, E2E-криптопротокол, остаточные риски);
  - `docs/report-zt/main.typ` — промежуточный отчёт по программному проекту к зачётной точке (ЗТ).
- Код сервера (Java 25, Spring Boot 4, PostgreSQL 18) будет добавлен на этапе реализации после сдачи ЗТ.

## Сборка документации в PDF

Требуется установленный [Typst](https://typst.app/).

```bash
make -C docs all
```

Собирает весь комплект к ЗТ в `docs/build/`:
- `docs/build/tz.pdf` — Техническое задание (ГОСТ 19.201-78);
- `docs/build/threat-model.pdf` — Модель угроз и обоснование схемы защиты;
- `docs/build/report-zt.pdf` — Промежуточный отчёт к ЗТ.

Отдельные цели: `make -C docs tz`, `tz-title`, `tz-body`, `threat-model`, `report-zt`, `watch-tz`.
