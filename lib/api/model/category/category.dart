import 'package:flutter/material.dart';
import 'package:news_flutter/l10n/app_localizations.dart';
import 'package:news_flutter/utils/app_assets.dart';

class Category {
  String id;
  String image;
  String title;

  Category({
    required this.id,
    required this.title,
    required this.image,
  });

  static List<Category> getCategoriesList({
    required bool isDark,
    required BuildContext context,
  }) {
    final l10n = AppLocalizations.of(context)!;

    return [
      Category(
        id: "general",
        title: l10n.general,
        image: isDark
            ? AppAssets.genralLightImage
            : AppAssets.genralDarkImage,
      ),

      Category(
        id: "business",
        title: l10n.business,
        image: isDark
            ? AppAssets.busniessLightImage
            : AppAssets.busniessDarkImage,
      ),

      Category(
        id: "science",
        title: l10n.science,
        image: isDark
            ? AppAssets.scienceLightImage
            : AppAssets.scienceDarkImage,
      ),

      Category(
        id: "health",
        title: l10n.health,
        image: isDark
            ? AppAssets.helthLightImage
            : AppAssets.helthDarkImage,
      ),

      Category(
        id: "entertainment",
        title: l10n.entertainment,
        image: isDark
            ? AppAssets.entertainmentLightImage
            : AppAssets.entertainmentDarkImage,
      ),

      Category(
        id: "technology",
        title: l10n.technology,
        image: isDark
            ? AppAssets.technologyLightImage
            : AppAssets.technologyDarkImage,
      ),

      Category(
        id: "sports",
        title: l10n.sports,
        image: isDark
            ? AppAssets.sportLightImage
            : AppAssets.sportDarkImage,
      ),
    ];
  }
}
