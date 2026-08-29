import 'package:flutter/material.dart';
import 'package:news_flutter/l10n/app_localizations.dart';
import 'package:news_flutter/ui/home_screen/home_screen.dart';
import 'package:news_flutter/utils/app_routes.dart';
import 'package:news_flutter/utils/app_theme.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Locale currentLocale = Locale("en");

  ThemeMode currentTheme = ThemeMode.light;

  void changeLanguage(Locale locale) {
    setState(() {
      currentLocale = locale;
    });
  }

  void changeTheme(ThemeMode themeMode) {
    setState(() {
      currentTheme = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      initialRoute: AppRoutes.homeRouteName,

      routes: {
        AppRoutes.homeRouteName: (context) => HomeScreen(
          onLanguageChange: changeLanguage,
          onThemeChange: changeTheme,
          currentTheme: currentTheme,
        ),
      },

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: currentTheme,

      locale: currentLocale,

      localizationsDelegates:
          AppLocalizations.localizationsDelegates,

      supportedLocales:
          AppLocalizations.supportedLocales,
    );
  }
}