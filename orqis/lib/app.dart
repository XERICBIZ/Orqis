import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:orqis/core/locale/locale_controller.dart';
import 'package:orqis/core/theme/app_theme.dart';
import 'package:orqis/navigation/app_router.dart';

class MyApp extends StatelessWidget {
  final LocaleController localeController;

  const MyApp({super.key, required this.localeController});

  @override
  Widget build(BuildContext context) {
    return LocaleScope(
      controller: localeController,
      child: ValueListenableBuilder<Locale>(
        valueListenable: localeController,
        builder: (context, locale, _) {
          return MaterialApp.router(
            title: 'ORQIS',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.themeFor(locale),
            routerConfig: AppRouter.router,
            locale: locale,
            supportedLocales: const [
              Locale('en'),
              Locale('hi'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}

