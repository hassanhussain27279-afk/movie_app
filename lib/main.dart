import 'package:flutter/material.dart';
import 'package:movie_app/core/localization/l10n/app_localizations.dart';
import 'package:movie_app/core/routing/app_router.dart';
import 'package:movie_app/core/theme/app_theme.dart';

void main() {
  runApp(const MovieApp());
}

final appRouter = AppRouter();

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: appRouter.config(),
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      locale: const Locale("en"),
      theme: AppTheme.getDarkThemeData(),
    );
  }
}
