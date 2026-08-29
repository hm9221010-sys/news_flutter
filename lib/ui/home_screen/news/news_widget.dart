import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/api_manager.dart';
import 'package:news_flutter/api/model/news.dart';
import 'package:news_flutter/api/model/news_response.dart';
import 'package:news_flutter/api/model/source.dart';
import 'package:news_flutter/l10n/app_localizations.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/widget/main_error_widget.dart';
import 'package:news_flutter/ui/home_screen/catigray_details/widget/main_loding_widget.dart';
import 'package:news_flutter/ui/home_screen/news/news_item.dart';
import 'package:news_flutter/utils/app_size.dart';

class NewsWidget extends StatefulWidget {
  final Source source;

  const NewsWidget({super.key,required this.source,});

  @override
  State<NewsWidget> createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  late Future<NewsResponse> newsFuture;

  // Pagination

  final ScrollController scrollController =
      ScrollController();

  List<News> newsList = [];

  int currentPage = 1;

  bool isLoadingMore = false;

  bool hasMore = true;

  @override
  void initState() {
    super.initState();

    newsFuture = ApiManager.getNewsBySourcesId(
      widget.source.id ?? "",
      page: currentPage,
    );

    scrollController.addListener(
      _scrollListener,
    );
  }
  void _scrollListener() {
    if (!scrollController.hasClients) {
      return;
    }

    final position = scrollController.position;

    if (position.pixels >=
            position.maxScrollExtent - 300 &&
        !isLoadingMore &&
        hasMore) {
      loadMoreNews();
    }
  }

  void refreshNews() {
    setState(() {
      currentPage = 1;
      newsList = [];
      isLoadingMore = false;
      hasMore = true;

      newsFuture =
          ApiManager.getNewsBySourcesId(
        widget.source.id ?? "",
        page: 1,
      );
      });
  }

  Future<void> loadMoreNews() async {
    if (isLoadingMore || !hasMore) {
      return;
    }

    setState(() {
      isLoadingMore = true;
    });

    try {
      final int nextPage =
          currentPage + 1;

      final NewsResponse response =
          await ApiManager.getNewsBySourcesId(
        widget.source.id ?? "",
        page: nextPage,
      );

      if (response.status != "ok") {
        setState(() {
          isLoadingMore = false;
        });

        return;
      }

      final List<News> newArticles =
          response.articles ?? [];
      if (newArticles.isEmpty) {
        setState(() {
          hasMore = false;
          isLoadingMore = false;
        });

        return;
      }
      setState(() {
        currentPage = nextPage;

        newsList.addAll(
          newArticles,
        );

        //  return less than 10
        if (newArticles.length < 10) {
          hasMore = false;
        }

        isLoadingMore = false;
      });
    } catch (e) {
     if (!mounted) {
        return;
      }

      setState(() {
        isLoadingMore = false;
      });
     }
  }

  @override
  void dispose() {
    scrollController.removeListener(
      _scrollListener,
    );

    scrollController.dispose();

    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<NewsResponse>(
      future: newsFuture,

      builder: (
        context,
        snapshot,
      ) {
  
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return const MainLodingWidget();
        }


        if (snapshot.hasError) {
          return MainErrorWidget(
            messageError:
                "Something went wrong",
            onPressed: refreshNews,
          );
        }

        if (!snapshot.hasData) {
          return MainErrorWidget(
            messageError:
                "No data found",
            onPressed: refreshNews,
          );
        }

        final NewsResponse response =
            snapshot.data!;

        if (response.status != "ok") {
          return MainErrorWidget(
            messageError:
                response.message ??
                    "Something went wrong",
            onPressed: refreshNews,
          );
        }

        if (newsList.isEmpty) {
          newsList =
              response.articles ?? [];
        }

        if (newsList.isEmpty) {
          return  Center(
            child: Text(
              AppLocalizations.of(context)!.no_news,
              style: Theme.of(context).textTheme.headlineLarge,
              
            ),
          );
        }

        return ListView.separated(
          controller:
              scrollController,

          padding: EdgeInsets.symmetric(
            vertical:
                context.height * 0.02,
          ),

          itemCount:
              newsList.length +
              (isLoadingMore ? 1 : 0),

          itemBuilder:
              (context, index) {

            if (index ==
                newsList.length) {
              return const Padding(
                padding:
                    EdgeInsets.all(20),

                child: Center(
                  child:
                      CircularProgressIndicator(),
                ),
              );
            }
            return NewsItem(
              news:
                  newsList[index],
            );
          },

          separatorBuilder:
              (context, index) {
            return SizedBox(
              height:
                  context.height * 0.02,
              );
          },
          );
      },
          );
  }


}