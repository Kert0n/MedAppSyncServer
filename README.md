# MedAppSyncServer

Серверная часть для приложения учёта лекарств (*Server Side for a Medication Tracking Application*).

Инициативный курсовой проект 2026–2027 (НИУ ВШЭ, ФКН, ОП «Программная инженерия»).

## Структура репозитория

- `docs/` — программная и проектная документация на базе Typst (архитектура единой конфигурации `term-paper.yaml` и общего ядра `shared/typst/core.typ` по мотивам `hse-coursework-docs`):
  - `docs/term-paper.yaml` — единые метаданные проекта, исполнителя и руководителей;
  - `docs/shared/typst/core.typ` — общий ГОСТ/ЕСПД-шаблон для ТЗ, ПЗ, ПМИ, РО и Текста программы, а также шаблон для документов ЗТ;
  - `docs/tz/` — исходники технического задания по ГОСТ 19.201-78 (`main.typ`, `body.typ`, `sections/*.typ`);
  - `docs/threat-model/main.typ` — модель угроз и обоснование схемы защиты (STRIDE, 152-ФЗ, E2E-криптопротокол, остаточные риски);
  - `docs/economics/wbs-ucp.xlsx`, `docs/economics/financial-model.xlsx` — формульные расчётные книги Excel (WBS/PERT, 21-пакетный CPM и UCP; TCO, 5-летняя модель Cash/Econ и стресс-тест 6 сценариев);
  - `docs/economics/MedAppSyncServer_WBS_UCP.pptx` и `docs/economics/speech-10min.md` — презентация в стиле ФКН и 10-минутный текст выступления по оценке трудоёмкости;
  - `docs/report-zt/main.typ` — промежуточный отчёт по программному проекту к зачётной точке (ЗТ).
- Код сервера (Java 25, Spring Boot 4, PostgreSQL 18) будет добавлен на этапе реализации после сдачи ЗТ.

## Готовые PDF (автосборка GitHub Actions)

Актуальные PDF автоматически собираются workflow [`.github/workflows/docs.yml`](.github/workflows/docs.yml) при каждом коммите в `docs/` и публикуются в релизе [`docs-latest`](https://github.com/Kert0n/MedAppSyncServer/releases/tag/docs-latest):
- [Техническое задание (`tz.pdf`)](https://github.com/Kert0n/MedAppSyncServer/releases/download/docs-latest/tz.pdf)
- [Модель угроз и обоснование схемы защиты (`threat-model.pdf`)](https://github.com/Kert0n/MedAppSyncServer/releases/download/docs-latest/threat-model.pdf)
- [Промежуточный отчёт к ЗТ (`report-zt.pdf`)](https://github.com/Kert0n/MedAppSyncServer/releases/download/docs-latest/report-zt.pdf)

## Локальная сборка документации в PDF

Требуется установленный [Typst](https://typst.app/).

```bash
make -C docs all
```

Собирает комплект к ЗТ в `docs/build/`:
- `docs/build/tz.pdf` — Техническое задание (ГОСТ 19.201-78);
- `docs/build/threat-model.pdf` — Модель угроз и обоснование схемы защиты;
- `docs/build/report-zt.pdf` — Промежуточный отчёт к ЗТ.

Отдельные цели: `make -C docs tz`, `tz-title`, `tz-body`, `threat-model`, `report-zt`, `watch-tz`.
