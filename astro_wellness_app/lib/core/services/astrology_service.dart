import 'dart:async';

class AstrologyService {
  // MOCK ENGINE: Returns fake data so we can design the UI safely.
  // TODO: Replace this with real API calls later.
  Future<Map<String, dynamic>> calculateNatalChart(DateTime birthDate, String birthPlace) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate server delay

    return {
      'Sun': _getSign(birthDate.month),
      'Moon': 'Taurus',
      'Mars': 'Aries',
      'Mercury': 'Gemini',
      'Jupiter': 'Sagittarius',
      'Venus': 'Libra',
      'Saturn': 'Capricorn',
      'Ascendant': 'Leo',
    };
  }

  String _getSign(int month) {
    const signs = [
      'Capricorn', 'Aquarius', 'Pisces', 'Aries', 'Taurus', 'Gemini',
      'Cancer', 'Leo', 'Virgo', 'Libra', 'Scorpio', 'Sagittarius'
    ];
    return signs[month - 1];
  }
}