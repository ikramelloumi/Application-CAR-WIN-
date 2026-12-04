import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/reminder.dart';
import '../models/user.dart';

/// Lecture / écriture dans SharedPreferences.
class LocalStorageService {
  static const _usersKey = 'users';
  static const _sessionKey = 'session_email';
  static const _remindersKey = 'reminders';

  Future<SharedPreferences> get _prefs => SharedPreferences.getInstance();

  // ----- utilisateurs -----
  Future<List<User>> getUsers() async {
    final p = await _prefs;
    final raw = p.getStringList(_usersKey) ?? [];
    return raw
        .map((e) => User.fromMap(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveUsers(List<User> users) async {
    final p = await _prefs;
    await p.setStringList(
        _usersKey, users.map((u) => jsonEncode(u.toMap())).toList());
  }

  // ----- session -----
  Future<String?> getSession() async => (await _prefs).getString(_sessionKey);

  Future<void> saveSession(String email) async =>
      (await _prefs).setString(_sessionKey, email);

  Future<void> clearSession() async => (await _prefs).remove(_sessionKey);

  // ----- rappels -----
  Future<List<Reminder>> getReminders() async {
    final p = await _prefs;
    final raw = p.getStringList(_remindersKey) ?? [];
    return raw
        .map((e) => Reminder.fromMap(jsonDecode(e) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveReminders(List<Reminder> list) async {
    final p = await _prefs;
    await p.setStringList(
        _remindersKey, list.map((r) => jsonEncode(r.toMap())).toList());
  }
}
