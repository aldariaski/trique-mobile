import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trique/core/bases/widgets/atoms/button.dart';
import 'package:trique/core/theme/base_colors.dart';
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

  group('Test authentication integration', () {
    testWidgets('Test authentication integration', (WidgetTester tester) async {
      await tester.pumpWidget(widget.call(const AuthenticationPage()));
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

      final findIconBackButton = find.byWidgetPredicate(
        (widget) =>
            widget is IconButton && widget.color == BaseColors.neutral70,
      );

      expect(findButtonMasuk, findsOneWidget);
      await tester.tap(findButtonMasuk);
      await tester.pumpAndSettle();

      expect(findIconBackButton, findsOneWidget);
      await tester.tap(findIconBackButton);
      await tester.pumpAndSettle();

      expect(findButtonDaftar, findsOneWidget);
      await tester.tap(findButtonDaftar);
    });

    testWidgets('Test authentication integration', (WidgetTester tester) async {
      await tester.pumpWidget(widget.call(const AuthenticationPage()));
      final findButtonMasuk = find.byWidgetPredicate(
        (widget) =>
            widget is Button &&
            widget.text == 'Masuk' &&
            widget.borderRadius == BorderRadius.circular(200) &&
            widget.hasBorder == true &&
            widget.buttonType == ButtonType.outlined,
      );

      final findIconBackButton = find.byWidgetPredicate(
        (widget) =>
            widget is IconButton && widget.color == BaseColors.neutral70,
      );

      expect(findButtonMasuk, findsOneWidget);
      await tester.tap(findButtonMasuk);
      await tester.pumpAndSettle();

      expect(findIconBackButton, findsOneWidget);
      await tester.tap(findIconBackButton);
    });
  });
}
