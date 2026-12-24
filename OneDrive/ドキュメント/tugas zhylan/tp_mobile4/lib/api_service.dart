import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article_model.dart';

class ApiService {
  static const String apiKey = '9c19cd6030514bdeae9dbce899b591ce';

  Future<List<Article>> fetchArticles() async {
    final url = Uri.https(
      'newsapi.org',
      '/v2/everything',
      {
        'q': 'Indonesia',
        'language': 'id',
        'sortBy': 'publishedAt',
        'pageSize': '20',
        'apiKey': apiKey,
      },
    );

    try {
      final response = await http.get(url);

      print('STATUS: ${response.statusCode}');
      print('BODY: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final List<dynamic> articlesJson = data['articles'];

        return articlesJson
            .map((json) => Article.fromJson(json))
            .toList();
      } else {
        throw Exception(
          'Gagal memuat berita: ${response.body}',
        );
      }
    } catch (e) {
      print('ERROR: $e');
      rethrow;
    }
  }
}