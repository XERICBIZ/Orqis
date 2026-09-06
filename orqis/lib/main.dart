import 'package:flutter/material.dart';

import 'app.dart';
import 'core/locale/locale_controller.dart';

void main() {
  final localeController = LocaleController();
  runApp(MyApp(localeController: localeController));
}
