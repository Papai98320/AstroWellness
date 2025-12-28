import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AIMappingScreen extends StatefulWidget {
  const AIMappingScreen({super.key});

  @override
  State<AIMappingScreen> createState() => _AIMappingScreenState();
}

class _AIMappingScreenState extends State<AIMappingScreen> {
  int _stepIndex = 0;
  
  // Updated to match the requested 8-point structure
  final List<String> _analysisSteps = [
    "Identifying Lagna & Chart Type...",
    "Mapping Planetary Placements...",
    "Analyzing Personality Traits...",
    "Scanning Emotional Patterns...",
    "Evaluating Relationships & Marriage...",
    "Calculating Career & Wealth Houses...",
    "Detecting Key Yogas & Doshas...",
    "Synthesizing Life Themes..."
  ];

  @override
  void initState() {
    super.initState();
    _runAnalysis();
  }

  void _runAnalysis() async {
    for (int i = 0; i < _analysisSteps.length; i++) {
      await Future.delayed(const Duration(milliseconds: 1000));
      if (mounted) setState(() => _stepIndex = i);
    }
    await Future.delayed(const Duration(milliseconds: 500));
    if (mounted) context.go('/answer-screen');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircularProgressIndicator(color: Color(0xFF00E5FF)),
            const SizedBox(height: 40),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                _analysisSteps[_stepIndex],
                key: ValueKey<int>(_stepIndex),
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}