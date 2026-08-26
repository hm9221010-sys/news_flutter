import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_flutter/api/model/news.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/widget/main_loding_widget.dart';
import 'package:news_flutter/ui/home_screen/news/news_details.dart';
import 'package:news_flutter/utils/app_size.dart';

class NewsItem extends StatelessWidget {
  final News news;

  const NewsItem({ super.key, required this.news,});

  @override
  Widget build(BuildContext context) {
    final height = context.height;
    final width = context.width;

    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NewsDetailsScreen(
              news: news,
            ),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.symmetric(
          horizontal: width * 0.03,
        ),
        padding: EdgeInsets.all(
          width * 0.03,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey.shade300,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: CachedNetworkImage(
                imageUrl: news.urlToImage ?? "",
                width: double.infinity,
                height: height * 0.25,
                fit: BoxFit.cover,
                placeholder: (context, url) {
                  return SizedBox(
                    width: double.infinity,
                    height: height * 0.25,
                    child: const Center(
                      child: MainLodingWidget(),
                    ),
                  );
                },
                errorWidget: (context, url, error) {
                  return Container(
                    width: double.infinity,
                    height: height * 0.25,
                    color: Colors.grey.shade300,
                    child: const Icon(
                      Icons.image_not_supported,
                      size: 50,
                    ),
                  );
                },
              ),
            ),

            SizedBox(
              height: height * 0.02,
            ),

            Text(
              news.title ?? "No Title",
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium,
            ),

            SizedBox(
              height: height * 0.015,
            ),

            if (news.description != null &&
                news.description!.isNotEmpty)
              Text(
                news.description!,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),

            SizedBox(
              height: height * 0.015,
            ),

            Row(
              children: [
                Expanded(
                  child: Text(
                    "By: ${news.author ?? "Unknown"}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ),

                const SizedBox(width: 10),

                Text(
                  _getDate(news.publishedAt),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
                ],
              ),
     ],
        ),
      ), );
  }

  String _getDate(String? date) {
    if (date == null || date.isEmpty) {
      return "";
    }

    try {
      return DateFormat(
        "dd/MM/yyyy",
      ).format(
        DateTime.parse(date),
      );
    } catch (e) {
        return "";
      }
  }

}