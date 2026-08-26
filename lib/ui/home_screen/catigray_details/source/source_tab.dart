import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/source.dart';

class SourceTab extends StatelessWidget {
  const SourceTab({super.key,required this.isSelected,required this.source});
  final Source source;
  final bool isSelected;



  @override
  Widget build(BuildContext context) {
    return Text(source.name??" ",
    style: isSelected ? Theme.of(context).textTheme.headlineLarge:
    Theme.of(context).textTheme.labelMedium
    );
  }
}