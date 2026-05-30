import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/word_model.dart';

class DictionaryService {
  static const String _baseUrl = 'https://api.dictionaryapi.dev/api/v2/entries';

  Future<List<Word>> searchWord(String word, String languageCode) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/$languageCode/${Uri.encodeComponent(word)}'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((item) => Word.fromJson(languageCode, item)).toList();
      } else if (response.statusCode == 404) {
        return [];
      } else {
        throw Exception('Failed to load word');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}