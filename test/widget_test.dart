import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog_uygulamasi/main.dart';

void main() {
  testWidgets('MiniCatalogApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MiniCatalogApp());
    expect(find.text('Discover'), findsOneWidget);
  });
}
