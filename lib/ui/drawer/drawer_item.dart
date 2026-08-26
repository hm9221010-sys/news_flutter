import 'package:flutter/material.dart';
import 'package:news_flutter/utils/app_color.dart';
import 'package:news_flutter/utils/app_size.dart';
import 'package:news_flutter/utils/app_style.dart';

class DrawerItem extends StatelessWidget {
  
  final IconData icon;
  final String title;

  const DrawerItem({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    var width=context.width;
    var height=context.height;
    return Padding(
      padding:  EdgeInsets.symmetric(
        horizontal: width*0.04
      ),
      child: Row(
        spacing: height*0.02,
        children: [   
          Icon(icon,
          color: AppColors.whiteColor,),
          Text(title,
          style: AppStyle.bold16White),
        ],
      ),
    );
  }
}