import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/word_model.dart';

class BookmarkProvider with ChangeNotifier {
  static const String _key = 'bookmarks';
  List<Word> _bookmarks = [];

  List<Word> get bookmarks => _bookmarks;

  Future<void> loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> data = prefs.getStringList(_key) ?? [];
    _bookmarks = data.map((item) => Word.fromJsonLocal(json.decode(item))).toList();
    notifyListeners();
  }

  Future<void> addBookmark(Word word) async {
    if (!isBookmarked(word.word)) {
      _bookmarks.insert(0, word);
      await _saveBookmarks();
      notifyListeners();
    }
  }

  Future<void> removeBookmark(String word) async {
    _bookmarks.removeWhere((w) => w.word == word);
    await _saveBookmarks();
    notifyListeners();
  }

  bool isBookmarked(String word) {
    return _bookmarks.any((w) => w.word.toLowerCase() == word.toLowerCase());
  }

  Future<void> _saveBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> data = _bookmarks.map((w) => json.encode(w.toJson())).toList();
    await prefs.setStringList(_key, data);
  }

  Future<void> clearAllBookmarks() async {
    _bookmarks = [];
    await _saveBookmarks();
    notifyListeners();
  }
}