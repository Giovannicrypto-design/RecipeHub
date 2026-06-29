import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = "https://www.themealdb.com/api/json/v1/1/";

  Future<List<dynamic>> fetchRecipes(String query) async {
    final url = Uri.parse("${baseUrl}search.php?s=$query");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["meals"] ?? [];
    } else {
      throw Exception("Erreur API : ${response.statusCode}");
    }
  }

  Future<Map<String, dynamic>> fetchRecipeDetail(String id) async {
    final url = Uri.parse("${baseUrl}lookup.php?i=$id");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["meals"][0];
    } else {
      throw Exception("Erreur API : ${response.statusCode}");
    }
  }
}
