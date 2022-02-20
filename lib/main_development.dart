import 'package:flutter/material.dart';
import 'package:trique/app.dart';
import 'package:trique/core/environments/config.dart';
import 'package:trique/core/environments/flavor.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Config.init(Flavor.development);
  const rootWidget = App();
  runApp(rootWidget);
}
