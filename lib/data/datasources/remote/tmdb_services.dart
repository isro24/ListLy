import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:translator/translator.dart';

class TMDBService {
  static const String _baseUrl = "https://api.themoviedb.org/3";
  static const String _apiKey = "adf22c5899ea39b2ecc60db9ad2ce5da";

  static final _translator = GoogleTranslator();

  static Future<String> translateToIndonesian(String? text) async {
    if (text == null || text.isEmpty) return '';
    try {
      final translation = await _translator.translate(text, to: 'id');
      return translation.text;
    } catch (e) {
      return text; 
    }
  }

  static Future<List<dynamic>> searchMovie(String query) async {
    final url = Uri.parse("$_baseUrl/search/movie?api_key=$_apiKey&language=en-US&query=$query");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    }
    return [];
  }

  static Future<List<dynamic>> searchTv(String query) async {
    final url = Uri.parse("$_baseUrl/search/tv?api_key=$_apiKey&language=en-US&query=$query");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      return jsonDecode(response.body)['results'];
    }
    return [];
  }

  static Future<Map<String, dynamic>?> getMovieDetail(int id, {bool translate = false}) async {
    final url = Uri.parse("$_baseUrl/movie/$id?api_key=$_apiKey&language=en-US");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (translate) {
        data['overview'] = await translateToIndonesian(data['overview']);
      }
      return data;
    }
    return null;
  }

  static Future<Map<String, dynamic>?> getTvDetail(int id, {bool translate = false}) async {
    final url = Uri.parse("$_baseUrl/tv/$id?api_key=$_apiKey&language=en-US");
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (translate) {
        data['overview'] = await translateToIndonesian(data['overview']);
      }
      return data;
    }
    return null;
  }
}
