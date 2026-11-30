import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:double_tap_to_exit/double_tap_to_exit.dart';

void main() {
  testWidgets('accepts a standalone material_ui SnackBar', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: DoubleTapToExit(
          snackBar: const SnackBar(content: Text('Tap again to exit!')),
          child: const Scaffold(body: Text('Home')),
        ),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.byType(DoubleTapToExit), findsOneWidget);
  });
}
