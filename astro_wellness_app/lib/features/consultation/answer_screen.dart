import 'package:flutter/material.dart';

class AnswerScreen extends StatelessWidget {
  final Map<String, dynamic>? chartData;

  const AnswerScreen({super.key, this.chartData});

  @override
  Widget build(BuildContext context) {
    const Color electricBlue = Color(0xFF00E5FF);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text("PROFESSIONAL ANALYSIS", style: TextStyle(color: electricBlue, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader("1. CHART BASICS"),
            _buildInfoCard("Lagna: ${chartData?['lagna'] ?? 'Virgo'} | Type: North Indian Vedic"),

            const SizedBox(height: 20),

            _buildSectionHeader("2. PLANETARY PLACEMENTS"),
            _buildPlanetTable(chartData?['planets'] ?? []),

            const SizedBox(height: 20),

            _buildSectionHeader("3. PERSONALITY & 4. EMOTIONS"),
            _buildAnalysisCard("Traits", chartData?['personality'] ?? "Introspective and service-oriented."),
            _buildAnalysisCard("Mind", chartData?['emotions'] ?? "Deeply sensitive and imaginative."),

            const SizedBox(height: 20),

            _buildSectionHeader("5. RELATIONSHIPS & 6. CAREER"),
            _buildAnalysisCard("Marriage", chartData?['relationships'] ?? "Karmic lessons in partnerships."),
            _buildAnalysisCard("Wealth", chartData?['career'] ?? "Success in technical or service fields."),

            const SizedBox(height: 20),

            _buildSectionHeader("7. KEY YOGAS / DOSHAS"),
            _buildInfoCard(chartData?['yogas'] ?? "Karmic Axis Activated (1-7)."),

            const SizedBox(height: 20),

            _buildSectionHeader("8. LIFE THEME"),
            _buildThemeCard(chartData?['theme'] ?? "Gains wisdom through service."),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey)),
  );

  Widget _buildInfoCard(String text) => Container(
    width: double.infinity, padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
    child: Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
  );

  Widget _buildPlanetTable(List planets) => Container(
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200)),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Table(
        children: [
          const TableRow(decoration: BoxDecoration(color: Color(0xFFF1F3F5)), children: [
            _PadText("Planet", bold: true), _PadText("Sign", bold: true), _PadText("House", bold: true),
          ]),
          for (var p in planets)
            TableRow(children: [_PadText(p['name']!), _PadText(p['sign']!), _PadText(p['house']!)]),
        ],
      ),
    ),
  );

  Widget _buildAnalysisCard(String title, String content) => Container(
    width: double.infinity, margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF00D1FF))),
      const SizedBox(height: 4),
      Text(content, style: const TextStyle(color: Colors.black87, height: 1.4)),
    ]),
  );

  Widget _buildThemeCard(String theme) => Container(
    padding: const EdgeInsets.all(20), width: double.infinity,
    decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(15)),
    child: Text(theme, style: const TextStyle(color: Colors.white, fontStyle: FontStyle.italic, fontSize: 15)),
  );
}

class _PadText extends StatelessWidget {
  final String text; final bool bold;
  const _PadText(this.text, {this.bold = false});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.all(12), child: Text(text, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)));
}