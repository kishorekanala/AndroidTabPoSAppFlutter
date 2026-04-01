import 'package:flutter_test/flutter_test.dart';
import 'package:android_tab_pos_app/main.dart';

void main() {
  testWidgets('POS app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PosApp());

    // Verify the POS header is displayed.
    expect(find.text('Point of Sale Terminal'), findsOneWidget);

    // Verify section titles are present.
    expect(find.text('Add Item'), findsOneWidget);
    expect(find.text('Cart'), findsOneWidget);
    expect(find.text('Transaction'), findsOneWidget);
  });
}
