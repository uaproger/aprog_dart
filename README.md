# aprog Dart

Утиліти Flutter для діагностики, форматування дати, доступу до вкладених даних і зберігання простих налаштувань. Репозиторій має назву `aprog_dart`, пакет на pub.dev — `aprog`.

## Встановлення

Потрібен Flutter SDK із Dart 3.10.7 або новішою сумісною версією Dart 3. З каталогу Flutter-застосунку виконайте:

```sh
flutter pub add aprog
```

Основний імпорт:

```dart
import 'package:aprog/aprog.dart';
```

## Вкладені дані й дати

```dart
final config = wrap({
  'items': [
    {'label': 'Перша позиція'},
  ],
});

final label = config.path('items.0.label', 'Без назви');
final formatted = date('Y-m-d H:i:s', DateTime.utc(2026, 12, 9, 8, 7, 6));
```

`get()` читає один ключ, `key()` повертає обгортку для подальших викликів, `path()` читає шлях через крапку. Для відсутніх або `null` значень можна задати резерв. `date()` працює з полями переданого `DateTime`, зберігаючи його UTC або локальну інтерпретацію. Підтримувані символи та інші деталі описані у [довіднику API](docs/API.md).

## Локальні налаштування

```dart
await Storage.set('preferences', {'locale': 'uk'});
final preferences = await Storage.get<Map<String, dynamic>>(
  'preferences',
  {'locale': 'uk'},
);
```

Під час запуску до `runApp()` спочатку викличте `WidgetsFlutterBinding.ensureInitialized()`. Передавайте значення, які можна закодувати в JSON. `Storage` використовує [shared_preferences](https://pub.dev/packages/shared_preferences) для некритичних налаштувань. Токени, паролі та інші чутливі дані зберігайте в захищеному сховищі. Вибір платформи залежить від Flutter SDK і версії плагіна.

## Діагностика

- `dump()` друкує значення з контекстом виклику.
- `dd()` після друку завершує нативний процес. Використовуйте його в діагностичному сценарії, де завершення процесу очікуване.
- `prettyJson()` форматує мапи та списки для читання в консолі. Для JSON, який піде в API або файл, використовуйте `jsonEncode()`.
- `terminal()` передає форматований JSON у Flutter `debugPrint()`. Перед друком приберіть токени, персональні дані та паролі.

## Розробка пакета

```sh
flutter pub get
dart analyze
flutter test
```

Тести сховища використовують підставну реалізацію `SharedPreferences`. Перевірку з реальним платформним сховищем проведіть у застосунку-споживачі.
