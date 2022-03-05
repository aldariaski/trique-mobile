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

  group('Test authentication page', () {
    testWidgets('Negative Case Test has not base appbar and input field',
        (WidgetTester tester) async {
      await tester.pumpWidget(widget.call(const AuthenticationPage()));
      final findBaseAppBar = find.byType(BaseAppBar);
      final findInputField = find.byType(InputField);

      expect(findBaseAppBar, findsNothing);
      expect(findInputField, findsNothing);
    });

    testWidgets(
        'Positive Case Test has logo, page view, trique text and button ',
        (WidgetTester tester) async {
      const assetName = 'assets/images/raw_logo.png';
      await tester.pumpWidget(widget.call(const AuthenticationPage()));

      final findLogo = find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName == assetName,
      );
      final findPageView = find.byType(PageView);
      final findButtonMasuk = find.byWidgetPredicate(
        (widget) =>
            widget is Button &&
            widget.text == 'Masuk' &&
            widget.borderRadius == BorderRadius.circular(200) &&
            widget.hasBorder == true &&
            widget.buttonType == ButtonType.outlined,
      );
      final findButtonDaftar = find.byWidgetPredicate(
        (widget) =>
            widget is Button &&
            widget.text == 'Daftar' &&
            widget.borderRadius == BorderRadius.circular(200) &&
            widget.hasBorder == true &&
            widget.buttonType == ButtonType.outlined,
      );

      expect(findLogo, findsOneWidget);
      expect(findPageView, findsOneWidget);
      expect(findButtonMasuk, findsOneWidget);
      expect(findButtonDaftar, findsOneWidget);
      await tester.pumpAndSettle(const Duration(seconds: 16));
    });
  });
}
