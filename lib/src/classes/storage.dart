import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Зберігає некритичні, сумісні з JSON налаштування.
class Storage {
  /// Повертає резервне значення за відсутності запису, помилки читання або типу.
  static Future<T?> get<T>(String key, [T? defaulting]) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(key);

      if (raw == null || raw.isEmpty) {
        return defaulting;
      }

      return jsonDecode(raw) as T;
    } catch (_) {
      return defaulting;
    }
  }

  /// Кодує значення як JSON. Повертає помилку, якщо запис відхилено.
  static Future<void> set(String key, dynamic data) async {
    final encoded = jsonEncode(data);
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString(key, encoded)) {
      throw StateError('Сховище не підтвердило збереження значення.');
    }
  }

  /// Перевіряє наявність ключа.
  static Future<bool> check(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(key);
  }

  /// Видаляє ключ. Повертає помилку, якщо видалення відхилено.
  static Future<void> delete(String key) async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.remove(key)) {
      throw StateError('Сховище не підтвердило видалення значення.');
    }
  }
}
