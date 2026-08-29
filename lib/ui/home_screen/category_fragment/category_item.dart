import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/category/category.dart';
import 'package:news_flutter/l10n/app_localizations.dart';
import 'package:news_flutter/utils/app_color.dart';
import 'package:news_flutter/utils/app_size.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.category,
    required this.index,
  });

  final Category category;
  final int index;

  @override
  Widget build(BuildContext context) {
    var height = context.height;
    var width = context.width;

    var isEven = index % 2 == 0;

    return Stack(
      alignment: isEven
          ? AlignmentDirectional.bottomEnd
          : AlignmentDirectional.bottomStart,
      children: [
       
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(
            category.image,
            width: width,
            height: height * 0.2,
            fit: BoxFit.cover,
          ),
        ),
    
        
        Container(
          margin: EdgeInsets.symmetric(
            horizontal: width * 0.04,
            vertical: height * 0.04,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: AppColors.greyColor,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: isEven
                ? TextDirection.rtl
                : TextDirection.ltr,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.only(
                  start :isEven?width*0.04:0,
                  end:!isEven?width*0.04:0,
                  
                ),
                
                child: Padding(
                  padding:  EdgeInsets.symmetric(
                    horizontal: width*0.01
                  ),
                  
                  child: Text(
                    AppLocalizations.of(context)!.view_all,
                    style: Theme.of(context)
                        .textTheme
                        .headlineMedium,
                        
                  ),
                ),
              ),
    
              CircleAvatar(
                radius: 30,
                backgroundColor:
                    Theme.of(context).primaryColor,
                child: Icon(
                  isEven ?Icons.arrow_forward_ios_outlined:
                  Icons.arrow_back_ios_outlined,
                  color: Theme.of(context).splashColor,size:25
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}