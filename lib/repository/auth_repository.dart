import 'package:beginner_proj/data/network/baseapiservices.dart';
import 'package:beginner_proj/data/network/networkservices.dart';
import 'package:beginner_proj/resources/news_urls.dart';

import '../model/NewsModel.dart';

class AuthRepository {
  Baseapiservices _apiservices = Networkservices();

  Future<NewsModel> newsData() async {
    try {
      final response = await _apiservices.getNews(NewsUrls.newsUrl);
      return response;
    } catch (e) {
      throw e;
    }
  }
}
