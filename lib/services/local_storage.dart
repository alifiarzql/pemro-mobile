import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class LocalStorage {
  static const _keyLogin = 'isLoggedIn';
  static const _keyUser = 'username';
  static const _keyPass = 'password';
  static const _keyNotes = 'notes';

  // LOGIN
  static Future<void> saveCredentials(String user, String pass) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_keyUser, user);
    await sp.setString(_keyPass, pass);
  }

  static Future<Map<String, String?>> getCredentials() async {
    final sp = await SharedPreferences.getInstance();
    return {
      'username': sp.getString(_keyUser),
      'password': sp.getString(_keyPass),
    };
  }

  static Future<void> setLoggedIn(bool value) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_keyLogin, value);
  }

  static Future<bool> isLoggedIn() async {
    final sp = await SharedPreferences.getInstance();
    return sp.getBool(_keyLogin) ?? false;
  }

  static Future<void> logout() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_keyLogin, false);
  }

  // NOTES
  static Future<List<Note>> getNotes() async {
    final sp = await SharedPreferences.getInstance();
    final raw = sp.getString(_keyNotes);
    if (raw == null) return [];
    final List decoded = jsonDecode(raw);
    return decoded.map((e) => Note.fromMap(e)).toList();
  }

  static Future<void> saveNotes(List<Note> notes) async {
    final sp = await SharedPreferences.getInstance();
    final encoded = jsonEncode(notes.map((n) => n.toMap()).toList());
    await sp.setString(_keyNotes, encoded);
  }
}
