import 'package:flutter_test/flutter_test.dart';
import 'package:endzone_customer/main.dart';

void main() {
  testWidgets('App launches smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const EndzoneCustomerApp());
  });
}
