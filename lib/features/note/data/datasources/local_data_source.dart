import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;
import 'package:vidavo/features/note/domain/entities/note.dart';

/// Local data source.
abstract class LocalDataSource {
  /// Save.
  Future<void> saveNote(Note note);

  /// Fetch.
  Future<List<Note>> getNotes();
}

/// LocalDataSourceImpl.
@LazySingleton(as: LocalDataSource)
class LocalDataSourceImpl implements LocalDataSource {
  /// Constructor.
  LocalDataSourceImpl(this.prefs);

  /// SharedPreferences.
  final SharedPreferences prefs;

  /// key.
  static const String _key = 'NOTES';

  @override
  Future<void> saveNote(Note note) async {
    final List<Note> notes = await getNotes();
    final List<Note> updated = <Note>[...notes, note];
    final String jsonString = jsonEncode(
      updated
          .map(
            (Note e) => <String, String>{
              'title': e.title,
              'message': e.message,
            },
          )
          .toList(),
    );
    await prefs.setString(_key, jsonString);
  }

  @override
  Future<List<Note>> getNotes() async {
    final String? jsonString = prefs.getString(_key);
    if (jsonString == null) {
      return <Note>[];
    }
    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded
        .map((dynamic e) => Note(title: e['title'], message: e['message']))
        .toList()
        .reversed
        .toList();
  }
}
