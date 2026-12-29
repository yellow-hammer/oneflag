# Изменения

Формат основан на [Keep a Changelog](https://keepachangelog.com/ru/1.0.0/),
версионирование - [semver](https://semver.org/lang/ru/).

## Не выпущено

### Добавлено

- Уведомления по WebSocket и пример для 1С.

### Изменено

- Минимальная версия OneScript — 2.2.1.
- При недоступной базе сервер не запускается.

### Исправлено

- В Docker Compose `ONEFLAG_PORT` задаёт только внешний порт.

## 0.1.0 - 2026-08-07

### Добавлено

- Первая версия: self-hosted сервис управления фича-флагами для OneScript
- Дашборд (htmx + Alpine), REST API, живое обновление по SSE
- Аудит в CloudEvents, оценка через OpenFeature SDK, CLI `oneflag serve`
