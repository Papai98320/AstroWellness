import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'services/chart_engine.dart'; // Ensure this import is exact

class ChartProcessingScreen extends StatefulWidget {
  const ChartProcessingScreen({super.key});

  @override
  State<ChartProcessingScreen> createState() => _ChartProcessingScreenState();
}

class _ChartProcessingScreenState extends State<ChartProcessingScreen> {
  @override
  void initState() {
    super.initState();
    _executeAnalysis();
  }

  Future<void> _executeAnalysis() async {
    try {
      // 1. Generate Data
      final uniqueResult = ChartEngine.generateAnalysis(
        planets: [
          {'name': 'Su', 'sign': 'Li', 'totalDeg': 199.4, 'isRetro': false},
          {'name': 'Mo', 'sign': 'Pi', 'totalDeg': 343.1, 'isRetro': false},
          {'name': 'Ma', 'sign': 'Pi', 'totalDeg': 353.5, 'isRetro': false},
          {'name': 'Me', 'sign': 'Sc', 'totalDeg': 213.0, 'isRetro': true},
          {'name': 'Ju', 'sign': 'Aq', 'totalDeg': 329.0, 'isRetro': false},
          {'name': 'Ve', 'sign': 'Sa', 'totalDeg': 243.5, 'isRetro': false},
          {'name': 'Sa', 'sign': 'Aq', 'totalDeg': 315.2, 'isRetro': false},
          {'name': 'Ra', 'sign': 'Ar', 'totalDeg': 21.0, 'isRetro': false},
          {'name': 'Ke', 'sign': 'Li', 'totalDeg': 201.0, 'isRetro': false},
        ],
        lagnaSign: "Vi",
        lagnaDeg: 12.75,
      );

      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        // Force navigation even if data is partial
        context.go('/birth-chart-result', extra: uniqueResult);
      }
    } catch (e) {
      debugPrint("Analysis Error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error calculating chart: $e")),
        );
        context.go('/dashboard'); // Go back to safety
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: Color(0xFF00E5FF)),
            SizedBox(height: 20),
            Text("Calculating Planetary Positions...", 
              style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}