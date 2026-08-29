import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/category/category.dart';
import 'package:news_flutter/l10n/app_localizations.dart';
import 'package:news_flutter/ui/home_screen/category_fragment/category_item.dart';
import 'package:news_flutter/utils/app_size.dart';

typedef OnCategoryClick = void Function(Category);

class CategoryFragment extends StatelessWidget {
  final OnCategoryClick onCategoryItemClick;

  const CategoryFragment({
    super.key,
    required this.onCategoryItemClick,
  });

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final width = context.width;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    final categoriesList = Category.getCategoriesList(
      isDark: isDark,
      context: context,
    );

    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.04,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${l10n.good_morning}\n'
              '${l10n.some_news}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),

            SizedBox(
              height: height * 0.02,
            ),

            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              itemBuilder: (context, index) {
                final category = categoriesList[index];

                return InkWell(
                  onTap: () {
                    onCategoryItemClick(category);
                  },
                  child: CategoryItem(
                    category: category,
                    index: index,
                  ),
                );
              },

              separatorBuilder: (context, index) {
                return SizedBox(
                  height: height * 0.02,
                );
              },

              itemCount: categoriesList.length,
            ),
          ],
        ),
      ),
    );
  }
}
