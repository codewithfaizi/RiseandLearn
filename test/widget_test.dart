
import 'package:flutter_test/flutter_test.dart';
import 'package:rise_and_learn/main.dart';

void main() {
  testWidgets('Rise and Learn app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const RiseAndLearnApp());

    expect(find.byType(RiseAndLearnApp), findsOneWidget);
  });
}

