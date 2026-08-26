import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_flutter/api/model/api_constant.dart';
import 'package:news_flutter/api/model/end_point.dart';
import 'package:news_flutter/api/model/news_response.dart';
import 'package:news_flutter/api/model/source_response.dart';

class ApiManager {

  
  static Future<SourceResponse> getSources(
    String categoryId,
  ) async {
    try {
      final Uri url = Uri.https(
        ApiConstant.baseUrl,
        EndApi.sourceApi,
        {
          "apiKey": ApiConstant.apiKey,
          "category": categoryId,
        },
      );

     
      final response = await http.get(url);

     
      if (response.statusCode != 200) {
        throw Exception(
          "Failed to load sources: ${response.statusCode}",
        );
      }

      final json = jsonDecode(response.body);

      return SourceResponse.fromJson(json);
    } catch (e) {
      
      rethrow;
    }
  }

  static Future<NewsResponse> getNewsBySourcesId(
    String sourceId, {
    int page = 1,
  }) async {
    try {
      final Uri url = Uri.https(
        ApiConstant.baseUrl,
        EndApi.newsApi,
        {
          "apiKey": ApiConstant.apiKey,
          "sources": sourceId,
          "page": page.toString(),
          "pageSize": "10",
        },
      );

     

      final response = await http.get(url);

      

      if (response.statusCode != 200) {
        throw Exception(
          "Failed to load news: ${response.statusCode}",
        );
      }

      final json = jsonDecode(response.body);

      return NewsResponse.fromJson(json);
    } catch (e) {
   
      rethrow;
    }
  }

  

  static Future<NewsResponse> searchNews(
    String query,
  ) async {
    try {
      final Uri url = Uri.https(
        ApiConstant.baseUrl,
        EndApi.newsApi,
        {
          "apiKey": ApiConstant.apiKey,
          "q": query,
          "sortBy": "publishedAt",
          "language": "en",
        },
      );


      final response = await http.get(url);


      if (response.statusCode != 200) {
        throw Exception(
          "Search failed: ${response.statusCode}",
        );
      }

      final json = jsonDecode(response.body);

      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}