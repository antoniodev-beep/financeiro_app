import 'package:flutter_test/flutter_test.dart';
import 'package:financeiro_app/main.dart';

void main() {
  testWidgets('Aplicativo inicia', (WidgetTester tester) async {
    await tester.pumpWidget(const FinanceiroApp());

    expect(find.text('Minhas finanças'), findsOneWidget);
  });
}
