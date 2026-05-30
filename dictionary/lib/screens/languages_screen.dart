import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/word_model.dart';
import '../theme/app_theme.dart';

class LanguagesScreen extends StatelessWidget {
  const LanguagesScreen({super.key});

  static const Map<String, List<String>> untranslatableWords = {
    'en': ['Serendipity', 'Limerence', 'Petrichor'],
    'es': ['Sobremesa', 'Meraki', 'Trepverter'],
    'fr': ['Retrouvailles', 'Dépaysement', 'Flâner'],
    'de': ['Fernweh', 'Schnapsidee', 'Backpfeifengesicht'],
    'it': ['Ciao', 'Dolce far niente', 'Sprezzatura'],
    'pt': ['Saudade', 'Desbundar', 'Cafuné'],
    'ru': ['Toska', 'Pochemuchka', 'Zaum'],
    'ar': ['Yaqout', 'Hikaya', 'Inshallah'],
    'hi': ['Atithi Devo Bhava', 'Namaste', 'Madhur'],
    'ja': ['Wabi-sabi', 'Ikigai', 'Mono no aware'],
    'ko': ['Nunchi', 'Jeong', 'Hanseong'],
    'zh': ['Mianzi', 'Guanxi', 'Tuhao'],
    'tl': ['Kilig', 'Maasim', 'Pagkilala'],
    'tr': ['Mahrem', 'Helal', 'Kismet'],
    'nl': ['Gezellig', 'Uitwaaien', 'Pecht'],
  };

  @override
  Widget build(BuildContext context) {
    final languages = Language.supportedLanguages;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Languages'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Explore Languages',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ).animate().fadeIn(),
            const SizedBox(height: 8),
            Text(
              'Lexify supports 15 languages with full dictionary support',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
            ).animate().fadeIn(delay: 100.ms),
            const SizedBox(height: 24),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.8,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: languages.length,
              itemBuilder: (context, index) {
                final lang = languages[index];
                return _LanguageCard(language: lang, index: index);
              },
            ),
            const SizedBox(height: 32),
            Text(
              'Untranslatable Words',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ).animate().fadeIn(delay: 300.ms),
            const SizedBox(height: 8),
            Text(
              'Beautiful words from around the world that have no direct translation',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey,
                  ),
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 16),
            ...untranslatableWords.entries.map((entry) {
              final langCode = entry.key;
              final words = entry.value;
              return _UntranslatableSection(
                language: Language.getByCode(langCode),
                words: words,
              );
            }),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  final Language language;
  final int index;

  const _LanguageCard({required this.language, required this.index});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Switch to ${language.name} in search'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                language.nativeName,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                language.name,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Colors.grey,
                    ),
              ),
            ],
          ),
        ),
      ),
    )
        .animate()
        .fadeIn(delay: Duration(milliseconds: index * 30))
        .scale(begin: const Offset(0.9, 0.9));
  }
}

class _UntranslatableSection extends StatelessWidget {
  final Language language;
  final List<String> words;

  const _UntranslatableSection({required this.language, required this.words});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                language.name,
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: words
              .map((word) => Chip(
                    label: Text(word),
                    backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                  ))
              .toList(),
        ),
      ],
    );
  }
}