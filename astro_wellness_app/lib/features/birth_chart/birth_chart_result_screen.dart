import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BirthChartResultScreen extends StatelessWidget {
  final Map<String, dynamic> chartData;

  const BirthChartResultScreen({
    super.key,
    required this.chartData,
  });

  static const Color accent = Color(0xFF00E5FF);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text(
            "JANAM KUNDLI",
            style: TextStyle(
              color: accent,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Colors.black,
          bottom: const TabBar(
            indicatorColor: accent,
            labelColor: accent,
            unselectedLabelColor: Colors.white54,
            tabs: [
              Tab(text: "Chart"),
              Tab(text: "Details"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _ChartTab(chartData),
            _DetailsTab(chartData),
          ],
        ),
      ),
    );
  }
}

/* -------------------- CHART TAB -------------------- */

class _ChartTab extends StatelessWidget {
  final Map<String, dynamic> data;

  const _ChartTab(this.data);

  @override
  Widget build(BuildContext context) {
    final List planets = data['planets'] ?? [];

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          const Text(
            "NORTH INDIAN VEDIC KUNDALI",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 20),
          AspectRatio(
            aspectRatio: 1,
            child: SvgPicture.string(
              _buildChartSVG(planets),
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  String _buildChartSVG(List planets) {
    final Map<int, List<Map<String, dynamic>>> houseMap = {};

    for (final p in planets) {
      final int house = p['house'];
      houseMap.putIfAbsent(house, () => []).add(p);
    }

    String planetText(int house, double x, double y) {
      final items = houseMap[house] ?? [];
      double dy = 0;

      return items.map((p) {
        final text = '''
<text x="$x" y="${y + dy}" font-size="3.8" font-weight="bold" fill="#2C3E50">
  ${p['name']} ${p['totalDeg']?.toStringAsFixed(1) ?? ''}
</text>
''';
        dy += 4.2;
        return text;
      }).join();
    }

    return '''
<svg viewBox="0 0 100 100" xmlns="http://www.w3.org/2000/svg">
  <rect width="100" height="100" fill="white"/>
  <rect x="2" y="2" width="96" height="96" fill="none" stroke="#FFB800" stroke-width="1.2"/>
  <path d="M2 2 L98 98 M98 2 L2 98 M50 2 L98 50 L50 98 L2 50 Z"
        fill="none" stroke="#FFB800" stroke-width="0.8"/>

  ${planetText(1, 41, 42)}
  ${planetText(2, 65, 35)}
  ${planetText(3, 82, 25)}
  ${planetText(4, 75, 48)}
  ${planetText(5, 82, 75)}
  ${planetText(6, 65, 65)}
  ${planetText(7, 41, 75)}
  ${planetText(8, 15, 65)}
  ${planetText(9, 5, 75)}
  ${planetText(10, 15, 48)}
  ${planetText(11, 5, 25)}
  ${planetText(12, 15, 35)}
</svg>
''';
  }
}

/* -------------------- DETAILS TAB -------------------- */

class _DetailsTab extends StatelessWidget {
  final Map<String, dynamic> data;

  const _DetailsTab(this.data);

  @override
  Widget build(BuildContext context) {
    final List planets = data['planets'] ?? [];
    final Map dasha = data['vimshottari_dasha'] ?? {};

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _row(
          "Lagna",
          "${data['lagna']?['sign']} (${data['lagna']?['degree']}°)",
        ),
        const Divider(),
        _row(
          "Dasha",
          "Current Mahadasha: ${dasha['mahadasha_lord'] ?? 'N/A'}",
        ),
        const Divider(),
        ...planets.map(
          (p) => _row(
            p['name'],
            "${p['status']} in ${p['sign']} (House ${p['house']})",
          ),
        ),
      ],
    );
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          const Spacer(),
          Flexible(child: Text(value, textAlign: TextAlign.right)),
        ],
      ),
    );
  }
}
