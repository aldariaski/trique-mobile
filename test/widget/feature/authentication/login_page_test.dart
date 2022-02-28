import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trique/core/bases/widgets/atoms/button.dart';
import 'package:trique/core/bases/widgets/molecules/input_field.dart';
import 'package:trique/core/bases/widgets/organisms/base_app_bar.dart';
import 'package:trique/features/authentication/presentation/pages/_pages.dart';

import '../../core.dart';

void main() {
  late PumperWidget widget;

  setUpAll(() {
    widget = (Widget? child) => scaffold(
          child: child,
        );
  });

  testWidgets('Test login page', (WidgetTester tester) async {
    await tester.pumpWidget(widget.call(const LoginPage()));

    final findSignInText = find.text('Sign In');
    final findSignInDescText = find.text('To continue, please sign in');
    final findBaseAppBar = find.byType(BaseAppBar);
    final findInputField = find.byType(InputField);
    final findSignInButton = find.byWidgetPredicate(
      (widget) => widget is Button && widget.text == 'Sign In',
    );

    expect(findSignInText, findsOneWidget);
    expect(findSignInDescText, findsOneWidget);
    expect(findBaseAppBar, findsOneWidget);
    expect(findInputField, findsWidgets);
    expect(findSignInButton, findsOneWidget);

    await tester.tap(findSignInButton);
  });
}
