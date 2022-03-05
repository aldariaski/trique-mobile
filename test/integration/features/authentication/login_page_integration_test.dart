import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trique/core/bases/widgets/atoms/button.dart';
import 'package:trique/core/bases/widgets/molecules/input_field.dart';
import 'package:trique/features/authentication/presentation/pages/_pages.dart';

import '../../../widget/core.dart';

void main() {
  late PumperWidget widget;

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
    widget = (Widget? child) => scaffold(
          child: child,
        );
  });

  group('Test Login integration', () {
    testWidgets('Positive Case submit Form', (WidgetTester tester) async {
      await tester.pumpWidget(widget.call(const LoginPage()));

      final findSignInButton = find.byWidgetPredicate(
        (widget) => widget is Button && widget.text == 'Sign In',
      );
      final findPasswordField = find.byWidgetPredicate(
        (widget) => widget is InputField && widget.label == 'Password',
      );
      final findEmailField = find.byWidgetPredicate(
        (widget) => widget is InputField && widget.label == 'Email',
      );

      expect(findEmailField, findsOneWidget);
      expect(findPasswordField, findsOneWidget);
      await tester.enterText(findEmailField, 'evan1001t@gmail.com');
      await tester.pump();

      await tester.enterText(findEmailField, 'evan1001t@gmail.com');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(findSignInButton, findsOneWidget);
      await tester.tap(findSignInButton);
    });
  });
}
