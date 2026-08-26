import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/api_manager.dart';
import 'package:news_flutter/api/model/category/category.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/source/source_wedgit.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/widget/main_error_widget.dart';
import 'package:news_flutter/utils/app_color.dart';

class CategryDetails extends StatefulWidget {
  final Category category;

  const CategryDetails({
    super.key,
    required this.category,
  });

  @override
  State<CategryDetails> createState() => _CategryDetailsState();
}

class _CategryDetailsState extends State<CategryDetails> {
  late Future<dynamic> sourcesFuture;

  @override
  void initState() {
    super.initState();

    sourcesFuture = ApiManager.getSources(
      widget.category.id,
    );
  }

  void retry() {
    setState(() {
      sourcesFuture = ApiManager.getSources(
        widget.category.id,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: sourcesFuture,
      builder: (context, snapshot) {
        // Loading
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(
              color: AppColors.greyColor,
            ),
          );
        }

        // Error
        if (snapshot.hasError) {
          return MainErrorWidget(
            messageError: "Something went wrong",
            onPressed: retry,
          );
        }

        // No data
        if (!snapshot.hasData) {
          return MainErrorWidget(
            messageError: "No data found",
            onPressed: retry,
          );
        }

        // Server error
        if (snapshot.data!.status != "ok") {
          return MainErrorWidget(
            messageError:
                snapshot.data!.message ?? "Something went wrong",
            onPressed: retry,
          );
        }

        // Success
        final sourcesList = snapshot.data!.sources ?? [];

        if (sourcesList.isEmpty) {
          return Center(
            child: Text(
              "No sources Item Found",
              style: Theme.of(context).textTheme.labelMedium,
            ),
          );
        }

        return SourceWedgit(
          sourcesList: sourcesList,
        );
      },
    );
  }
}