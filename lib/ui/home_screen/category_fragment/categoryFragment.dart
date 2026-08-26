import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/category/category.dart';
import 'package:news_flutter/ui/home_screen/category_fragment/category_item.dart';
import 'package:news_flutter/utils/app_size.dart';
typedef onCategoryClick=void Function(Category);
class Categoryfragment extends StatelessWidget {
  final onCategoryClick onCategoryItemClick;
  const Categoryfragment({super.key,required this.onCategoryItemClick});

  @override
  Widget build(BuildContext context) {
    var height=context.height;
    var width=context.width;
    var categriesList=Category.getCategoresList(isDark: true);
    return Padding(
      padding:  EdgeInsets.symmetric(
        horizontal: width*0.04
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 0.03,
          children: [
            Text("Good Morning\nHere is Some News For You",
            style: Theme.of(context).textTheme.headlineMedium),
            SizedBox(height: height*0.02,),
        
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (context,index){
                return InkWell(
                  onTap: (){
                    onCategoryItemClick(categriesList[index]);
                  },
                  child: CategoryItem(category: categriesList[index],index: index,));
              }, 
              separatorBuilder: (context,index){
                return SizedBox(height: height*0.02,);
              }, 
              itemCount: categriesList.length
              )
          ],
        ),
      ),
    );
  }
}