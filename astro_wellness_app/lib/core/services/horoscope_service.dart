import 'dart:convert';
import 'package:http/http.dart' as http;

class HoroscopeService {
  // Using a stable public API for horoscope data
  static const String _baseUrl = "https://aztro.sameerkumar.website";

  Future<Map<String, dynamic>> getDailyHoroscope(String sign) async {
    try {
      // Fetches today's data for the specific zodiac sign
      final response = await http.post(
        Uri.parse("$_baseUrl/?sign=$sign&day=today"),
      );

      if (response.statusCode == 200) {
        return json.decode(response.body) as Map<String, dynamic>;
      } else {
        throw Exception("Failed to align with the stars: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Cosmic Connection Error: $e");
    }
  }
}