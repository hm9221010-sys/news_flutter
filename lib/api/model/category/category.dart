import 'package:news_flutter/utils/app_assets.dart';

class Category{
  String id;
  String image;
  String title;
  Category({
    required this.id,required this.title,required this.image
  });
/*
     
*/
  static List<Category>getCategoresList({required bool isDark}){
    return[
     Category(id: "general", title: "General", image:isDark ? AppAssets.genralLightImage:AppAssets.genralDarkImage),
     Category(id: "business", title: "Business", image:isDark ? AppAssets.busniessLightImage:AppAssets.busniessDarkImage),
     Category(id: "science", title: "science", image:isDark ? AppAssets.scienceLightImage:AppAssets.scienceDarkImage),
     Category(id: "health", title: "health", image:isDark ? AppAssets.helthLightImage:AppAssets.helthDarkImage),
     Category(id: "entertainment", title: "entertainment", image:isDark ?  AppAssets.entertainmentLightImage:AppAssets.entertainmentDarkImage),
     Category(id: "technology", title: "technology", image:isDark ?  AppAssets.technologyLightImage:AppAssets.technologyDarkImage),
     Category(id: "sports", title: "sports", image:isDark ?  AppAssets.sportLightImage:AppAssets.sportDarkImage),

    ];
  }
}