import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trique/core/bases/widgets/molecules/input_field.dart';

import '../../core.dart';

void main() {
  late PumperWidget widget;

  setUpAll(() {
    widget = (Widget? child) => scaffold(
          child: child,
        );
  });

  testWidgets('Test input field molecule', (WidgetTester tester) async {
    const labelText = 'Mock field';

    // Find widget by predicate.
    final mockButton = find.byType(InputField);
    await tester.pumpWidget(
      widget.call(
        const InputField(
          label: labelText,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(mockButton, findsOneWidget);
  });
}
