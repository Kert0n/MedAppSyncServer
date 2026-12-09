# MedAppSyncServer

Серверная часть для приложения учёта лекарств (*Server Side for a Medication Tracking Application*).

Инициативный курсовой проект 2026–2027 (НИУ ВШЭ, ФКН, ОП «Программная инженерия»).

## Структура репозитория

- `docs/` — программная документация по ЕСПД на базе Typst (архитектура единой конфигурации `term-paper.yaml` и общего ядра `shared/typst/core.typ` по мотивам `hse-coursework-docs`):
  - `docs/term-paper.yaml` — единые метаданные проекта, исполнителя и руководителей;
  - `docs/shared/typst/core.typ` — общий ГОСТ/ЕСПД-шаблон для ТЗ, ПЗ, ПМИ, РО и Текста программы;
  - `docs/tz/` — исходники технического задания (`main.typ`, `body.typ`, `sections/*.typ`).
- Код сервера (Java, Spring Boot, PostgreSQL) будет добавлен после утверждения ТЗ.

## Сборка ТЗ в PDF

Требуется установленный [Typst](https://typst.app/).

```bash
make -C docs tz
```

Результат собирается в `docs/build/tz.pdf`. Для автоматической пересборки при правках:

```bash
make -C docs watch-tz
```
