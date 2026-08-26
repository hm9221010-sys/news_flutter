import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/api_manager.dart';
import 'package:news_flutter/utils/app_size.dart';

class MainErrorWidget extends StatelessWidget {
  final String messageError;
  final VoidCallback onPressed;
  const MainErrorWidget({super.key,required this.messageError,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: context.height*0.04,
          children: [
            Text(messageError,
            style: Theme.of(context).textTheme.labelMedium,),
            ElevatedButton(
              onPressed:onPressed,
             child: Text("Try Agian",
             style:  Theme.of(context).textTheme.labelMedium,))

          ],
        );
      }
  }
