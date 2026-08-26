import 'package:flutter/material.dart';
import 'package:news_flutter/ui/home_screen/home_screen.dart';
import 'package:news_flutter/utils/app_routes.dart';
import 'package:news_flutter/utils/app_theme.dart';


void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  //const MyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName:(context) => HomeScreen(),
      },
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,


    );
  }
}