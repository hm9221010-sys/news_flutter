import 'package:flutter/material.dart';
import 'package:news_flutter/api/model/api_manager.dart';
import 'package:news_flutter/api/model/news_response.dart';
import 'package:news_flutter/l10n/app_localizations.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController =
      TextEditingController();

  Future<NewsResponse>? searchFuture;

  void searchNews() {
    final query = searchController.text.trim();

    if (query.isEmpty) {
      return;
    }

    setState(() {
      searchFuture = ApiManager.searchNews(query);
    });
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text(AppLocalizations.of(context)!.search),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            /// Search Bar
            TextField(
              controller: searchController,
              style: Theme.of(context).textTheme.labelSmall,
              textInputAction: TextInputAction.search,
              onSubmitted: (value) {
                searchNews();
              },

             decoration: InputDecoration(
                     hintText: AppLocalizations.of(context)!.search,
                     prefixIcon:  Icon(
                  Icons.search,
                ),
                suffixIcon: IconButton(
                  onPressed: searchNews,
                  icon:  Icon(
                    Icons.arrow_forward,
                  ),
                ),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

             SizedBox(height: 20),
            /// Search Result
            Expanded(
              child: searchFuture == null?  
              Center(
                      child: Text(
                        "Search for news",
                        style: TextStyle(
                          fontSize: 18,
                        ),
                      ),
                    )
                  : FutureBuilder<NewsResponse>(
                      future: searchFuture,
                      builder: (
                        context,
                        snapshot,
                      ) {
                   /// Loading
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child:
                                CircularProgressIndicator(),
                          );
                        }
                        /// Error
                        if (snapshot.hasError) {
                          return Center(
                            child: Text(
                              "Something went wrong",
                            ),
                          );
                        }
                        /// No data
                        if (!snapshot.hasData ||
                            snapshot.data!.articles ==
                                null ||
                            snapshot.data!.articles!
                                .isEmpty) {
                          return  Center(
                            child: Text(
                              "No news found",
                            ),
                          );
                        }

                        final articles =
                            snapshot.data!.articles!;

                        /// Results
                        return ListView.builder(
                          itemCount: articles.length,
                          itemBuilder:
                              (context, index) {
                            final news =
                                articles[index];
                            return Card(
                              margin:
                                   EdgeInsets.only(
                                bottom: 12,
                              ),

                              child: Padding(
                                padding:
                                    const EdgeInsets.all(
                                  10,
                                ),

                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                       children: [
                                    /// Image
                                    if (news.urlToImage !=  null && news.urlToImage!.isNotEmpty)
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(10),
                                        child:
                                            Image.network(
                                          news.urlToImage!,
                                          height: 180,
                                          width:
                                              double.infinity,
                                          fit: BoxFit.cover,

                                          errorBuilder:(
                                            context,
                                            error,
                                            stackTrace,
                                          ) {
                                            return Container(
                                              height: 180,
                                              color:
                                                  Colors.grey,
                                              child:
                                                   Icon(
                                                Icons
                                                    .image_not_supported,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 10,),

                                    /// Title
                                    Text(
                                      news.title ?? "",
                                      maxLines: 2,
                                      overflow:
                                          TextOverflow.ellipsis,
                                      style:
                                          const TextStyle(
                                        fontSize: 18,
                                        fontWeight:
                                            FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 8,),
                                    /// Description
                                    Text(
                                      news.description ??
                                          "",
                                      maxLines: 3,
                                      overflow:
                                          TextOverflow
                                              .ellipsis,
                                    ),],
                                ),
                                 ),
                            );
                          },
                        );
                      }, ),
            ),
                 ],
          ),  ),
      );
  }
}