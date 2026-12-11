## Невипущені зміни

- Читання `Storage` повертає резервне значення без друку ключа чи помилки. Запис і видалення повідомляють про відмову платформи.
- `path()` підтримує індекси списків. `date()` підтримує екранування символів і двозначний рік для коротких і довгих років.
- `printInChunks()` відхиляє недодатний розмір фрагмента.
- Додано український довідник API й регресійні тести Flutter. Згенеровані локальні файли Flutter виключено з Git.

## 1.1.1
- Додано функцію `date()` за прикладом як у PHP

## 1.1.0
- Незначні внутрішні виправлення та прибирання коду
- Minor internal fixes and cleanup

## 1.0.5
- Додано клас `Storage` для роботи з локальним сховищем `(get / set / check / delete)`
- Added `Storage` class for local storage handling

## 1.0.4
- Додано функцію обробки даних у консолі для iOS — `terminal(value)`
- Оновлено функціонал `wrap(value)`
- Added iOS console-safe output helper `terminal(value)`
- Updated `wrap(value)` functionality

## 1.0.3
- Додано `isEmpty(value)`
- Додано `isNull(value)`
- Додано безпечний парсер `wrap(value)`
- Added `isEmpty(value)` helper
- Added `isNull(value)` helper
- Added safe data wrapper `wrap(value)`

## 1.0.2
- Невеликі правки `README`
- Minor `README` edits

## 1.0.1
- Оновлено `README` та документацію
- Updated `README` and documentation

## 1.0.0
- Початковий реліз
- Initial release
- ANSI color helpers
- `dump()` та `dd()` debug utilities
