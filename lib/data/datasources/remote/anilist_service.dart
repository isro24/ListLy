import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:html/parser.dart' as html_parser;
import 'package:translator/translator.dart';

class AniListService {
  static const _url = 'https://graphql.anilist.co';

  static String cleanDescription(String? description) {
    if (description == null || description.isEmpty) return '';
    final document = html_parser.parse(description);
    return document.body?.text.trim() ?? '';
  }

  static final translator = GoogleTranslator();

  static Future<String> translateToIndonesian(String text) async {
    final translation = await translator.translate(text, to: 'id');
    return translation.text;
  }

static Future<Map<String, dynamic>?> fetchFromAniList(
  String title, {
  String? type, 
  bool isAdult = false,
  String? countryCode, 
}) async {
  const query = r'''
    query ($title: String, $type: MediaType, $isAdult: Boolean, $country: CountryCode) {
      Page(perPage: 15) {
        media(search: $title, type: $type, isAdult: $isAdult, countryOfOrigin: $country) {
          id
          type
          status
          countryOfOrigin
          title {
            romaji
            english
            native
          }
          description(asHtml: false)
          genres
          averageScore
          coverImage {
            extraLarge
            large
          }
          bannerImage
          isAdult
        }
      }
    }
  ''';

  final response = await http.post(
    Uri.parse(_url),
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "query": query,
      "variables": {
        "title": title,
        "type": type, 
        "isAdult": isAdult,
        "country": countryCode,
      },
    }),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    final media = data['data']['Page']['media'];
    if (media != null && media.isNotEmpty) {
      return media.first;
    }
  }
  return null;
}


}
