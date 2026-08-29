import 'dart:html' as html;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_flutter/api/model/news.dart';
import 'package:news_flutter/l10n/app_localizations.dart';

class NewsDetailsScreen extends StatelessWidget {
  final News news;

  const NewsDetailsScreen({
    super.key,
    required this.news,
  });

  String getDate(String? date) {
    if (date == null || date.isEmpty) {
      return "";
    }

    try {
      return DateFormat("dd/MM/yyyy").format(
        DateTime.parse(date),
      );
    } catch (e) {
      return "";
    }
  } 
  void openArticle(BuildContext context) {
    if (news.url == null || news.url!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Article link is not available"),
        ),
      );
      return;
    }

    html.window.open(
      news.url!,
      '_blank',
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool hasImage =
        news.urlToImage != null &&
        news.urlToImage!.isNotEmpty;

    final bool hasUrl =
        news.url != null &&
        news.url!.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title:  Text(AppLocalizations.of(context)!.article),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

          
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: hasImage
                  ? CachedNetworkImage(
                      imageUrl: news.urlToImage!,
                      width: double.infinity,
                      height: 250,
                      fit: BoxFit.cover,

                      placeholder: (context, url) {
                        return  SizedBox(
                          height: 240,
                          child: Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      },

                      errorWidget: (context, url, error) {
                        return Container(
                          width: double.infinity,
                          height: 240,
                          color: Colors.grey.shade300,
                          child: const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              size: 50,
                            ),
                          ),
                        );
                      },
                    )
                  : Container(
                      width: double.infinity,
                      height: 240,
                      color: Colors.grey.shade300,
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          size: 50,
                        ),
                      ),
                    ),
            ),

          SizedBox(height: 20),
          
            Text(
              news.title ?? "No Title",
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),

             SizedBox(height: 12),       
            Row(
              children: [
                Expanded(
                  child: Text(
                    "By: ${news.author ?? "Unknown"}",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall,
                  ),
                ),
                Text(
                  getDate(news.publishedAt),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall,
                ),
              ],
            ),
            if (news.description != null &&
                news.description!.isNotEmpty) ...[
              Text(
                news.description!,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),

         
            ],

           
            if (news.content != null &&
                news.content!.isNotEmpty)
              Text(
                news.content!,
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(
                      height: 1.6,
                    ),
              ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                
                onPressed: hasUrl
                    ? () => openArticle(context)
                    : null,
               
                label:  Text(
                  AppLocalizations.of(context)!.view_full_article,
                  style: Theme.of(context).textTheme.labelLarge
                ),
              ),
            ),

           SizedBox(height: 30),
            ],
          ),
      ),
   );  
  }


}