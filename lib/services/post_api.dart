import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:posts_app/model/post_model.dart';

class PostApi {
  final String baseUrl = "jsonplaceholder.typicode.com";

  Future<List<PostModel>> getPosts() async {
    try {
      var response = await http.get(Uri.https(baseUrl, "posts"));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data.map((json) => PostModel.fromJson(json)).toList();
      } else {
        throw Exception('Erro ao carregar posts: ${response.statusCode}');
      }
    } catch (e) {
      rethrow;
    }
  }
}
