import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trique/core/bases/widgets/atoms/button.dart';
import 'package:trique/core/bases/widgets/molecules/input_field.dart';
import 'package:trique/features/authentication/presentation/pages/_pages.dart';

import '../../core.dart';

void main() {
  late PumperWidget widget;

  setUpAll(() {
    widget = (Widget? child) => scaffold(
          child: child,
        );
  });

  group('Test Register Page', () {
    testWidgets('Positive case Has Input Fields and Sign Up Button',
        (WidgetTester tester) async {
      const dy = 300.0;
      await tester.pumpWidget(widget.call(const RegisterPage()));

      final findInputFields = find.byType(InputField);
      final findSignUpDescText = find.text('To continue, please sign up');
      final findSignUpButton = find.byWidgetPredicate(
        (widget) => widget is Button && widget.text == 'Sign Up',
      );

      expect(findInputFields, findsWidgets);
      expect(findSignUpDescText, findsOneWidget);

      final gesture = await tester
          .startGesture(const Offset(0, dy)); //Position of the scrollview
      await gesture.moveBy(const Offset(0, -dy)); //How much to scroll by
      await tester.pump();

      expect(findSignUpButton, findsOneWidget);
    });
  });
}
