import 'package:flutter_test/flutter_test.dart';
import 'package:agrismart_ai/main.dart';

void main() {
  testWidgets('AgriSmart AI dashboard loads', (WidgetTester tester) async {
    await tester.pumpWidget(const AgriSmartApp());

    expect(find.text('AgriSmart AI'), findsOneWidget);
    expect(find.text('Farming Services'), findsOneWidget);
    expect(find.text('AI Plant Doctor'), findsOneWidget);
  });
}
