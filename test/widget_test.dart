import 'package:flutter_test/flutter_test.dart';
import 'package:task_bloom/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    // Note: This may still fail in a real test environment because Firebase is not mocked,
    // but it fixes the compilation error where MyApp was not found.
    await tester.pumpWidget(const TaskBloomApp());

    // Verify that our app title or a key element is present.
    expect(find.text('TaskBloom'), findsOneWidget);
  });
}
