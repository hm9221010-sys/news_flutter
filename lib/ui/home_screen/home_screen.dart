import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/category/category.dart';
import 'package:news_flutter/ui/drawer/home_drawer.dart';
import 'package:news_flutter/ui/home_screen/category_fragment/categoryFragment.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/categry_Details.dart';
import 'package:news_flutter/ui/searchScreen/search_screen.dart';
import 'package:news_flutter/utils/app_color.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor,

        title: Text(
          selectedCategory == null
              ? "Home"
              : selectedCategory!.title,
          style: Theme.of(context).textTheme.headlineMedium,
        ),

        centerTitle: true,

        // 🔍 Search Icon
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SearchScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.search,
            ),
          ),
        ],
      ),

      drawer: Drawer(
        backgroundColor: AppColors.blackColor,

        child: HomeDrawer(
          onDrawerClick: onDrawerItemClick,
        ),
      ),

      body: selectedCategory == null
          ? Categoryfragment(
              onCategoryItemClick:
                  onCategoryItemClick,
            )
          : CategryDetails(
              category: selectedCategory!,
            ),
    );
  }
}