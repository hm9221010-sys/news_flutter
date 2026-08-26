import 'package:flutter/material.dart';
import 'package:news_flutter/utils/app_color.dart';
import 'package:news_flutter/utils/app_size.dart';

class DeviderItem extends StatelessWidget {
  const DeviderItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: AppColors.whiteColor,
      thickness: 2,
      indent: context.width*0.06,
      endIndent: context.width*0.06,
    );
  }
}