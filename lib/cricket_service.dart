import 'dart:convert';
import 'package:http/http.dart' as http;

class CricketService {
  static const String _baseUrl =
      "https://cricbuzz-cricket.p.rapidapi.com/matches/v1/recent";

  static const Map<String, String> _headers = {
    "X-RapidAPI-Key": "1107d3fc68mshdfa12cf8af50235p1a3b1djsn3b8fe50d249a",
    "X-RapidAPI-Host": "cricbuzz-cricket.p.rapidapi.com",
  };

  static Future<List<dynamic>> fetchRecentMatches() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl), headers: _headers);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data["typeMatches"] ?? [];
      } else {
        // Print error details for debugging
        print("❌ Error Code: ${response.statusCode}");
        print("❌ Response Body: ${response.body}");
        throw Exception("Failed to load matches");
      }
    } catch (e) {
      print("❌ Exception: $e");
      rethrow;
    }
  }
}
