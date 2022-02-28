import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:states_rebuilder/states_rebuilder.dart';
import 'package:trique/app.dart';
import 'package:trique/l10n/l10n.dart';
import 'package:trique/services/navigation.dart';

typedef PumperWidget = Widget Function(Widget widget);

Widget material(Widget child) {
  return Injector(
    inject: [
      Inject(NavigationService.new),
      Inject(Dio.new),
    ],
    builder: (BuildContext context) {
      return MaterialApp(
        navigatorKey: nav.navigatorKey,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: child,
      );
    },
  );
}

Widget scaffold({
  PreferredSizeWidget? appBar,
  Widget? child,
  Widget? botNav,
}) {
  return material(
    Scaffold(
      appBar: appBar,
      body: child,
      bottomNavigationBar: botNav,
    ),
  );
}
