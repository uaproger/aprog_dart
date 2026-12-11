import 'dart:async';
import 'dart:convert';

import 'package:aprog/aprog.dart' show Storage, date, printInChunks, wrap;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AprogWrapper', () {
    test('читає індекси списку та зберігає текстові ключі мапи', () {
      final data = wrap({
        'rows': [
          {'name': 'Тест'},
        ],
        'labels': {'0': 'Нуль'},
      });

      expect(data.path('rows.0.name'), 'Тест');
      expect(data.path('labels.0'), 'Нуль');
      expect(data.path('rows.4.name', 'Немає'), 'Немає');
    });
  });

  group('date', () {
    test('форматує дату й букви з екрануванням', () {
      final value = DateTime.utc(2026, 12, 9, 8, 7, 6);
      expect(date('Y-m-d H:i:s', value), '2026-12-09 08:07:06');
      expect(date(r'\m: n, \s: s', value), 'm: 12, s: 06');
    });

    test('дві цифри року доступні також для коротких і довгих років', () {
      expect(date('y', DateTime.utc(7)), '07');
      expect(date('y', DateTime.utc(12026)), '26');
    });
  });

  test('розмір фрагмента журналу має бути додатним', () {
    expect(() => printInChunks('тест', chunkSize: 0), throwsArgumentError);
    expect(() => printInChunks('тест', chunkSize: -1), throwsArgumentError);
  });

  group('Storage', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('записує JSON, перевіряє і видаляє ключ', () async {
      await Storage.set('prefs', {'locale': 'uk'});
      expect(await Storage.check('prefs'), isTrue);
      expect(await Storage.get<Map<String, dynamic>>('prefs'), {
        'locale': 'uk',
      });
      await Storage.delete('prefs');
      expect(await Storage.check('prefs'), isFalse);
      expect(await Storage.get<String>('prefs', 'Типово'), 'Типово');
    });

    test('пошкоджене значення й інший тип дають резерв без журналу', () async {
      SharedPreferences.setMockInitialValues({'broken': '{', 'number': '42'});
      final printed = <String>[];

      await runZoned(
        () async {
          expect(await Storage.get<String>('broken', 'Резерв'), 'Резерв');
          expect(await Storage.get<String>('number', 'Резерв'), 'Резерв');
        },
        zoneSpecification: ZoneSpecification(
          print: (_, _, _, message) => printed.add(message),
        ),
      );

      expect(printed, isEmpty);
    });

    test('значення поза JSON повертає помилку запису', () async {
      await expectLater(
        Storage.set('prefs', Object()),
        throwsA(isA<JsonUnsupportedObjectError>()),
      );
      expect(await Storage.check('prefs'), isFalse);
    });
  });
}
