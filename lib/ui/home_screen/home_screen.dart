import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/category/category.dart';
import 'package:news_flutter/l10n/app_localizations.dart';
import 'package:news_flutter/ui/drawer/home_drawer.dart';
import 'package:news_flutter/ui/home_screen/category_fragment/category_Fragment.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/categry_Details.dart';
import 'package:news_flutter/ui/searchScreen/search_screen.dart';
import 'package:news_flutter/utils/app_color.dart';

class HomeScreen extends StatefulWidget {
  final Function(Locale) onLanguageChange;
  final Function(ThemeMode) onThemeChange;
  final ThemeMode currentTheme;

  HomeScreen({
    super.key,
    required this.onLanguageChange,
    required this.onThemeChange,
    required this.currentTheme,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Category? selectedCategory;

  void onCategoryItemClick(Category newCategory) {
    setState(() {
      selectedCategory = newCategory;
    });
  }

  void onDrawerItemClick() {
    setState(() {
      selectedCategory = null;
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,

        title: Text(
          selectedCategory == null
              ? local.home
              : selectedCategory!.title,

          style: Theme.of(context)
              .textTheme
              .headlineMedium,
        ),

        centerTitle: true,

        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SearchScreen(),
                ),
              );
            },
            icon: Icon(
              Icons.search,
            ),
          ),
        ],
      ),

      drawer: Drawer(
        backgroundColor: AppColors.blackColor,

        child: HomeDrawer(
          onDrawerClick: onDrawerItemClick,
          onLanguageChange: widget.onLanguageChange,
          onThemeChange: widget.onThemeChange,
          currentTheme: widget.currentTheme,
        ),
      ),

      body: selectedCategory == null
          ? CategoryFragment(
              onCategoryItemClick:
                  onCategoryItemClick,
            )
          : CategryDetails(
              category: selectedCategory!,
            ),
    );
  }
}