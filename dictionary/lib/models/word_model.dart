class Language {
  final String code;
  final String name;
  final String nativeName;

  const Language({
    required this.code,
    required this.name,
    required this.nativeName,
  });

  static const List<Language> supportedLanguages = [
    Language(code: 'en', name: 'English', nativeName: 'English'),
    Language(code: 'es', name: 'Spanish', nativeName: 'Español'),
    Language(code: 'fr', name: 'French', nativeName: 'Français'),
    Language(code: 'de', name: 'German', nativeName: 'Deutsch'),
    Language(code: 'it', name: 'Italian', nativeName: 'Italiano'),
    Language(code: 'pt', name: 'Portuguese', nativeName: 'Português'),
    Language(code: 'ru', name: 'Russian', nativeName: 'Русский'),
    Language(code: 'ar', name: 'Arabic', nativeName: 'العربية'),
    Language(code: 'hi', name: 'Hindi', nativeName: 'हिन्दी'),
    Language(code: 'ja', name: 'Japanese', nativeName: '日本語'),
    Language(code: 'ko', name: 'Korean', nativeName: '한국어'),
    Language(code: 'zh', name: 'Chinese', nativeName: '中文'),
    Language(code: 'tl', name: 'Filipino', nativeName: 'Filipino'),
    Language(code: 'tr', name: 'Turkish', nativeName: 'Türkçe'),
    Language(code: 'nl', name: 'Dutch', nativeName: 'Nederlands'),
  ];

  static Language getByCode(String code) {
    return supportedLanguages.firstWhere(
      (lang) => lang.code == code,
      orElse: () => supportedLanguages.first,
    );
  }
}

class Phonetic {
  final String? text;
  final String? audio;

  Phonetic({this.text, this.audio});

  factory Phonetic.fromJson(Map<String, dynamic> json) {
    return Phonetic(
      text: json['text'],
      audio: json['audio'],
    );
  }
}

class Definition {
  final String definition;
  final String? example;
  final List<String> synonyms;

  Definition({
    required this.definition,
    this.example,
    this.synonyms = const [],
  });

  factory Definition.fromJson(Map<String, dynamic> json) {
    return Definition(
      definition: json['definition'] ?? '',
      example: json['example'],
      synonyms: List<String>.from(json['synonyms'] ?? []),
    );
  }
}

class Meaning {
  final String partOfSpeech;
  final List<Definition> definitions;

  Meaning({
    required this.partOfSpeech,
    required this.definitions,
  });

  factory Meaning.fromJson(Map<String, dynamic> json) {
    return Meaning(
      partOfSpeech: json['partOfSpeech'] ?? '',
      definitions: (json['definitions'] as List?)
              ?.map((d) => Definition.fromJson(d))
              .toList() ??
          [],
    );
  }
}

class Word {
  final String word;
  final String languageCode;
  final String? phonetic;
  final List<Phonetic> phonetics;
  final List<Meaning> meanings;

  Word({
    required this.word,
    required this.languageCode,
    this.phonetic,
    required this.phonetics,
    required this.meanings,
  });

  factory Word.fromJson(String langCode, Map<String, dynamic> json) {
    return Word(
      word: json['word'] ?? '',
      languageCode: langCode,
      phonetic: json['phonetic'],
      phonetics: (json['phonetics'] as List?)
              ?.map((p) => Phonetic.fromJson(p))
              .toList() ??
          [],
      meanings: (json['meanings'] as List?)
              ?.map((m) => Meaning.fromJson(m))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'word': word,
      'languageCode': languageCode,
      'phonetic': phonetic,
      'phonetics': phonetics.map((p) => {'text': p.text, 'audio': p.audio}).toList(),
      'meanings': meanings
          .map((m) => {
                'partOfSpeech': m.partOfSpeech,
                'definitions': m.definitions
                    .map((d) => {
                          'definition': d.definition,
                          'example': d.example,
                          'synonyms': d.synonyms
                        })
                    .toList()
              })
          .toList(),
    };
  }

  factory Word.fromJsonLocal(Map<String, dynamic> json) {
    return Word(
      word: json['word'],
      languageCode: json['languageCode'],
      phonetic: json['phonetic'],
      phonetics: (json['phonetics'] as List?)
              ?.map((p) => Phonetic.fromJson(p))
              .toList() ??
          [],
      meanings: (json['meanings'] as List?)
              ?.map((m) => Meaning.fromJson(m))
              .toList() ??
          [],
    );
  }

  String? get audioUrl {
    for (var p in phonetics) {
      if (p.audio != null && p.audio!.isNotEmpty) {
        return p.audio;
      }
    }
    return null;
  }
}