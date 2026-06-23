import 'package:flutter_test/flutter_test.dart';
import 'package:football_trivia/main.dart';

void main() {
  testWidgets('App launches and shows home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const FootballTriviaApp());
    expect(find.text('Football Trivia'), findsOneWidget);
    expect(find.text('Quick Play'), findsOneWidget);
  });
}
