import 'package:flutter/material.dart';
import 'package:news_flutter/utils/app_color.dart';

class MainLodingWidget extends StatelessWidget {
  const MainLodingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
          child: CircularProgressIndicator(
            color: AppColors.greyColor,
          ),
        );
  }
}