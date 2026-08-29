import 'package:flutter/material.dart';
import 'package:news_flutter/l10n/app_localizations.dart';
import 'package:news_flutter/ui/drawer/config_item.dart';
import 'package:news_flutter/ui/drawer/devider_item.dart';
import 'package:news_flutter/ui/drawer/drawer_item.dart';
import 'package:news_flutter/utils/app_color.dart';
import 'package:news_flutter/utils/app_size.dart';
import 'package:news_flutter/utils/app_style.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onDrawerClick;
  final Function(Locale) onLanguageChange;
  final Function(ThemeMode) onThemeChange;
  final ThemeMode currentTheme;

  HomeDrawer({
    super.key,
    required this.onDrawerClick,
    required this.onLanguageChange,
    required this.onThemeChange,
    required this.currentTheme,
  });

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final local = AppLocalizations.of(context)!;

    final bool isArabic =
        Localizations.localeOf(context).languageCode == 'ar';

    return Column(
      spacing: height * 0.02,
      children: [
        Container(
          alignment: Alignment.center,
          height: height * 0.18,
          color: AppColors.whiteColor,
          child: Text(
            local.news_app,
            style: AppStyle.bold120Black,
          ),
        ),

        InkWell(
          onTap: onDrawerClick,
          child: DrawerItem(
            icon: Icons.home,
            title: local.go_to_home,
          ),
        ),

        DeviderItem(),

        DrawerItem(
          icon: Icons.brightness_6_outlined,
          title: local.theme,
        ),

        ConfigItem(
          onPressed: () {
            showThemeOptions(context);
          },
          text: currentTheme == ThemeMode.dark
              ? local.dark
              : local.light,
        ),

        DeviderItem(),

        DrawerItem(
          icon: Icons.language_outlined,
          title: local.language,
        ),

        ConfigItem(
          onPressed: () {
            showLanguageOptions(context);
          },
          text: isArabic
              ? local.arabic
              : local.english,
        ),
      ],
    );
  }

  void showLanguageOptions(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(local.language),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.language),

                title: Text(local.english),

                onTap: () {
                  onLanguageChange(
                    Locale('en'),
                  );

                  Navigator.pop(context);
                },
              ),

              ListTile(
                leading: Icon(Icons.language),

                title: Text(local.arabic),

                onTap: () {
                  onLanguageChange(
                    Locale('ar'),
                  );

                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void showThemeOptions(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(local.theme),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.light_mode),

                title: Text(local.light),

                onTap: () {
                  onThemeChange(
                    ThemeMode.light,
                  );

                  Navigator.pop(context);
                },
              ),

              ListTile(
                leading: Icon(Icons.dark_mode),

                title: Text(local.dark),

                onTap: () {
                  onThemeChange(
                    ThemeMode.dark,
                  );

                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}