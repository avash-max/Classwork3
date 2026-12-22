import 'package:flutter_test/flutter_test.dart';
import 'package:classwork_3/app.dart';

void main() {
  testWidgets('Dashboard is displayed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Classwork 3'), findsOneWidget);
    expect(find.text('Welcome to Classwork 3'), findsOneWidget);
  });
}