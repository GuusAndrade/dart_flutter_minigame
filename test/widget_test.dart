import 'package:flutter_test/flutter_test.dart';

import 'package:dart_flutter_minigame/app.dart';

void main() {
  testWidgets('App loads home hero', (WidgetTester tester) async {
    await tester.pumpWidget(const CodeQuestApp());
    await tester.pumpAndSettle();

    expect(find.textContaining('Code Quest'), findsOneWidget);
    expect(find.text('Escolha seu caminho'), findsOneWidget);
  });
}
