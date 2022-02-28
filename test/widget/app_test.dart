import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:states_rebuilder/states_rebuilder.dart';
import 'package:trique/app.dart';
import 'package:trique/services/shared_preferences_service.dart';

import '../firebase_app_mocks.dart';

void main() {
  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
    setupFirebaseAppMocks();
  });

  testWidgets('Test app page', (WidgetTester tester) async {
    await Firebase.initializeApp();
    await SharedPreferencesService.init();
    await tester.pumpWidget(const App());
    await tester.pumpAndSettle();

    final findMaterialApp = find.byType(MaterialApp);
    final findInjector = find.byType(Injector);

    expect(findMaterialApp, findsOneWidget);
    expect(findInjector, findsOneWidget);
  });
}
