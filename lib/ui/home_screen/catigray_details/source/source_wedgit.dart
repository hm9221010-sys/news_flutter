import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/source.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/source/source_tab.dart';
import 'package:news_flutter/ui/home_screen/news/news_widget.dart';
import 'package:news_flutter/utils/app_color.dart';
import 'package:news_flutter/utils/app_size.dart';

class SourceWedgit extends StatefulWidget {
  final List<Source> sourcesList;

  const SourceWedgit({
    super.key,
    required this.sourcesList,
  });

  @override
  State<SourceWedgit> createState() => _SourceWedgitState();
}

class _SourceWedgitState extends State<SourceWedgit> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Column(
        children: [
          TabBar(
            isScrollable: true,
            dividerColor: AppColors.transparentColor,
            indicatorColor: Theme.of(context).splashColor,
            tabAlignment: TabAlignment.start,

            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },

            tabs: List.generate(
              widget.sourcesList.length,
              (index) {
                return SourceTab(
                  isSelected: selectedIndex == index,
                  source: widget.sourcesList[index],
                );
              },
            ),
          ),

          SizedBox(
            height: context.height * 0.02,
          ),

          Expanded(
            child: NewsWidget(
              key: ValueKey(
                widget.sourcesList[selectedIndex].id,
              ),
              source: widget.sourcesList[selectedIndex],
            ),
          ),
        ],
      ),
    );
  }
}