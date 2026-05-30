import 'package:flutter/foundation.dart';
import '../models/word_model.dart';
import '../services/dictionary_service.dart';

class DictionaryProvider with ChangeNotifier {
  final DictionaryService _service = DictionaryService();

  List<Word> _results = [];
  List<String> _recentSearches = [];
  bool _isLoading = false;
  String? _error;
  String _selectedLanguageCode = 'en';

  List<Word> get results => _results;
  List<String> get recentSearches => _recentSearches;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get selectedLanguageCode => _selectedLanguageCode;
  Language get selectedLanguage => Language.getByCode(_selectedLanguageCode);

  void setLanguage(String code) {
    _selectedLanguageCode = code;
    notifyListeners();
  }

  Future<void> searchWord(String word) async {
    if (word.trim().isEmpty) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _results = await _service.searchWord(word, _selectedLanguageCode);
      if (_results.isNotEmpty) {
        _addToRecent(word);
      }
    } catch (e) {
      _error = e.toString();
      _results = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  void _addToRecent(String word) {
    _recentSearches.remove(word);
    _recentSearches.insert(0, word);
    if (_recentSearches.length > 20) {
      _recentSearches = _recentSearches.sublist(0, 20);
    }
    notifyListeners();
  }

  void clearRecentSearches() {
    _recentSearches = [];
    notifyListeners();
  }

  void clearResults() {
    _results = [];
    _error = null;
    notifyListeners();
  }
}