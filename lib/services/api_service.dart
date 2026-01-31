import 'dart:convert';

import 'package:hiru_news/models/basic_news_model.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class ApiService {
  String baseUrl = 'https://hirunews.vercel.app/api';

  Future<List<BasicNewsModel>> getLatestNews() async {
    try {
      final endpoint = '$baseUrl/latest-news?limit=5';
      final response = await http.get(Uri.parse(endpoint));
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        List<dynamic> newsList = body['data'];

        List<BasicNewsModel> news = newsList
            .map((e) => BasicNewsModel.fromMap(e as Map<String, dynamic>))
            .toList();

        return news;
      } else {
        return [];
      }
    } catch (e) {
      Logger().e(e);
      return [];
    }
  }

  Future<List<BasicNewsModel>> getGeneralNews() async {
    try {
      final endpoint = '$baseUrl/category/general';
      final response = await http.get(Uri.parse(endpoint));
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final newsDataList = body['data'] as List<dynamic>;
        Logger().e(newsDataList);

        final newsList = newsDataList
            .map(
              (newsData) =>
                  BasicNewsModel.fromMap(newsData as Map<String, dynamic>),
            )
            .toList();
        Logger().e(newsList.length);
        return newsList;
      } else {
        Logger().e(response.statusCode);
        return [];
      }
    } catch (e) {
      Logger().e(e);
      return [];
    }
  }
}
