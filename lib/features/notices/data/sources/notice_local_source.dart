import 'dart:convert';

import 'package:notice_101/core/utils/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NoticeLocalSource {
  NoticeLocalSource({required this._prefs});

  final SharedPreferencesWithCache _prefs;

  Map<String, bool> readFlags() {
    final saved = _prefs.getString(StorageKeys.readFlags);
    if (saved == null) return {};

    return (jsonDecode(saved) as Map<String, dynamic>).cast<String, bool>();
  }

  Future<void> markRead(Iterable<String> ids) => _prefs.setString(
    StorageKeys.readFlags,
    jsonEncode({...readFlags(), for (final id in ids) id: true}),
  );
}
