import 'package:flutter_test/flutter_test.dart';
import 'package:dictionary/main.dart';
import 'package:provider/provider.dart';
import 'package:dictionary/providers/dictionary_provider.dart';
import 'package:dictionary/providers/bookmark_provider.dart';
import 'package:dictionary/providers/theme_provider.dart';

void main() {
  testWidgets('Lexify app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => DictionaryProvider()),
          ChangeNotifierProvider(create: (_) => BookmarkProvider()),
          ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ],
        child: const LexifyApp(),
      ),
    );
    expect(find.text('Lexify'), findsOneWidget);
  });
}