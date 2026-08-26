import 'package:flutter/material.dart';
import 'package:news_flutter/ui/drawer/config_item.dart';
import 'package:news_flutter/ui/drawer/devider_item.dart';
import 'package:news_flutter/ui/drawer/drawer_item.dart';
import 'package:news_flutter/utils/app_color.dart';
import 'package:news_flutter/utils/app_size.dart';
import 'package:news_flutter/utils/app_style.dart';

class HomeDrawer extends StatelessWidget {
  final VoidCallback onDrawerClick;

  const HomeDrawer({
    super.key,
    required this.onDrawerClick,
  });

  @override
  Widget build(BuildContext context) {
    final height = context.height;

    return Column(
      spacing: height * 0.02,
      children: [
        Container(
          alignment: Alignment.center,
          height: height * 0.18,
          color: AppColors.whiteColor,
          child: Text(
            "News App",
            style: AppStyle.bold120Black,
          ),
        ),

       
        InkWell(
          onTap: onDrawerClick,
          child: const DrawerItem(
            icon: Icons.home,
            title: "Go To Home",
          ),
        ),

        const DeviderItem(),

    
        const DrawerItem(
          icon: Icons.brightness_6_outlined,
          title: "Theme",
        ),

        ConfigItem(
          onPressed: () {
            // todo: show theme options
          },
          text: "Dark",
        ),

        const DeviderItem(),

       
        const DrawerItem(
          icon: Icons.language_outlined,
          title: "Language",
        ),

        ConfigItem(
          onPressed: () {
            // todo: show language options
          },
          text: "English",
        ),
      ],
    );
  }
}