import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:untitled1/data/models/models.dart';

class ApiHelper {
  static Future<ArticlesList> getArticles() async {
    Uri url = Uri.https("newsapi.org", "/v2/everything", {
      "q": "tesla",
      "from": "2026-03-24",
      "sortBy": "publishedAt",
      "apiKey": "412e583df53242c3bbda22e5125f42b8",
    });
    var response = await http.get(url);
    String responseBody = response.body;
    var json = jsonDecode(responseBody);
    return ArticlesList.fromJson(json);
  }
}
