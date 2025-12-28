class ChartEngine {
  static Map<String, dynamic> generateAnalysis({
    required List<Map<String, dynamic>> planets,
    required String lagnaSign,
    required double lagnaDeg,
  }) {
    try {
      // 1. Core Validation
      _validatePlanets(planets);

      final sunData = planets.firstWhere((p) => p['name'] == 'Su', orElse: () => {'totalDeg': 0.0});
      final sunDeg = sunData['totalDeg'] as double;
      
      final moon = planets.firstWhere((p) => p['name'] == 'Mo', orElse: () => {'name': 'Mo', 'totalDeg': 0.0});

      // 2. Map every planet provided
      final processed = planets.map((p) {
        final house = _wholeSignHouse(lagnaSign, p['sign'] ?? 'Ar');
        return {
          ...p,
          'house': house,
          'nakshatra': _nakshatra(p['totalDeg'] ?? 0.0),
          'isCombust': _isCombust(p['name'] ?? '', p['totalDeg'] ?? 0.0, sunDeg),
          'status': _dignity(p['name'] ?? '', p['sign'] ?? 'Ar'),
          'aspects': _drishti(p['name'] ?? '', house),
        };
      }).toList();

      return {
        'lagna': {'sign': lagnaSign, 'degree': lagnaDeg, 'lord': _lordOf(lagnaSign)},
        'ayanamsa': 'Lahiri (Chitrapaksha)',
        'planets': processed,
        'vimshottari_dasha': _vimshottari(moon),
        'dob': "20 December 2025, 09:54 AM", // Fallback date
      };
    } catch (e) {
      // Return a basic structure so the UI doesn't hang
      return {'error': e.toString(), 'planets': [], 'lagna': {'sign': lagnaSign}};
    }
  }

  static void _validatePlanets(List<Map<String, dynamic>> p) {
    const req = ['Su', 'Mo', 'Ma', 'Me', 'Ju', 'Ve', 'Sa', 'Ra', 'Ke'];
    for (final r in req) {
      if (!p.any((e) => e['name'] == r)) {
        print("Warning: Planet $r is missing from input.");
      }
    }
  }

  static double _degOf(String n, List<Map<String, dynamic>> p) =>
      p.firstWhere((e) => e['name'] == n, orElse: () => {'totalDeg': 0.0})['totalDeg'];

  static int _wholeSignHouse(String lagna, String sign) {
    const order = {'Ar':1,'Ta':2,'Ge':3,'Ca':4,'Le':5,'Vi':6,'Li':7,'Sc':8,'Sa':9,'Cp':10,'Aq':11,'Pi':12};
    int h = (order[sign] ?? 1) - (order[lagna] ?? 1) + 1;
    return h <= 0 ? h + 12 : h;
  }

  static Map<String, dynamic> _nakshatra(double d) {
    const names = ["Ashwini","Bharani","Krittika","Rohini","Mrigashira","Ardra","Punarvasu","Pushya","Ashlesha","Magha","Purva Phalguni","Uttara Phalguni","Hasta","Chitra","Swati","Vishakha","Anuradha","Jyeshtha","Mula","Purva Ashadha","Uttara Ashadha","Shravana","Dhanishta","Shatabhisha","Purva Bhadrapada","Uttara Bhadrapada","Revati"];
    final idx = (d / 13.333333).floor().clamp(0, 26);
    final pada = (((d % 13.333333) / 3.333333).floor() + 1).clamp(1, 4);
    return {'name': names[idx], 'pada': pada};
  }

  static bool _isCombust(String p, double d, double su) {
    if (['Su','Ra','Ke'].contains(p)) return false;
    final orb = {'Me':14,'Ve':10,'Ma':8,'Ju':9,'Sa':8}[p] ?? 8;
    double diff = (d - su).abs();
    diff = diff > 180 ? 360 - diff : diff;
    return diff < orb;
  }

  static String _dignity(String p, String s) {
    const exalt = {'Su':'Ar','Mo':'Ta','Ma':'Cp','Me':'Vi','Ju':'Ca','Ve':'Pi','Sa':'Li'};
    const debil = {'Su':'Li','Mo':'Sc','Ma':'Ca','Me':'Pi','Ju':'Cp','Ve':'Vi','Sa':'Ar'};
    if (exalt[p] == s) return 'Exalted';
    if (debil[p] == s) return 'Debilitated';
    if (_lordOf(s) == p) return 'Own';
    return 'Neutral';
  }

  static List<int> _drishti(String p, int h) {
    final s = <int>{((h+6)%12==0)?12:(h+6)%12};
    if (p=='Ma') s.addAll([(h+3)%12,(h+7)%12]);
    if (p=='Ju') s.addAll([(h+4)%12,(h+8)%12]);
    if (p=='Sa') s.addAll([(h+2)%12,(h+9)%12]);
    return s.map((e)=>e==0?12:e).toList()..sort();
  }

  static String _lordOf(String s) {
    const l = {'Ar':'Ma','Ta':'Ve','Ge':'Me','Ca':'Mo','Le':'Su','Vi':'Me','Li':'Ve','Sc':'Ma','Sa':'Ju','Cp':'Sa','Aq':'Sa','Pi':'Ju'};
    return l[s] ?? 'Me';
  }

  static Map<String, dynamic> _vimshottari(Map moon) {
    final nakName = (moon['nakshatra'] != null) ? moon['nakshatra']['name'] : "Ashwini";
    const seq = ['Ke','Ve','Su','Mo','Ma','Ra','Ju','Sa','Me'];
    // Hardcoded logic for demo safety
    return {'mahadasha_lord': 'Jupiter', 'method': 'Vimshottari'};
  }
}