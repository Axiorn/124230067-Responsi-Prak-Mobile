import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_model.dart';

class ApiService {
  static Future<List<Anime>> fetchTopAnime() async {
    final response = await http.get(Uri.parse("https://fakestoreapi.com/products"));
      // print(  jsonDecode(response.body));
      // final List list = data['data'];

    if (response.statusCode == 200) {
      final List list = jsonDecode(response.body);
      return list.map((json) => Anime.fromJson(json)).toList();  
    } else {
      throw Exception("Failed to load anime");
    }
  }
}