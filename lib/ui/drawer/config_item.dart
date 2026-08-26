import 'package:flutter/material.dart';
import 'package:news_flutter/utils/app_color.dart';
import 'package:news_flutter/utils/app_size.dart';
import 'package:news_flutter/utils/app_style.dart';

class ConfigItem extends StatelessWidget {
  const ConfigItem({super.key,required this.onPressed,required this.text});
  final String text;
  final VoidCallback onPressed;


  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: context.width*0.06
      ),
       padding: EdgeInsets.symmetric(
        horizontal: context.width*0.04
      ),
      
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.whiteColor,
          width: 2
        )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text,style: AppStyle.medium20White,),
          IconButton(
            onPressed: onPressed,
             icon: Icon(Icons.arrow_drop_down_outlined,size: 25,
             color: AppColors.whiteColor,)
             )
        ],
      ),
    );
  }
}