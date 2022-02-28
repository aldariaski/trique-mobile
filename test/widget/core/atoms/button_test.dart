import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trique/core/bases/widgets/atoms/button.dart';

import '../../core.dart';

void main() {
  late PumperWidget widget;

  setUpAll(() {
    widget = (Widget? child) => scaffold(
          child: child,
        );
  });

  testWidgets('Test button atom', (WidgetTester tester) async {
    const buttonText = 'Mock Button';

    // Find widget by predicate.
    final mockButton = find.byWidgetPredicate(
      (widget) =>
          widget is Button &&
          widget.text == buttonText &&
          widget.buttonType == ButtonType.outlined &&
          !widget.isLoading,
    );
    await tester.pumpWidget(
      widget.call(
        const Button(
          text: buttonText,
          buttonType: ButtonType.outlined,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(mockButton, findsOneWidget);
  });
}
