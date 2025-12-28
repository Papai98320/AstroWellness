import 'package:flutter/material.dart';

class NatalChartScreen extends StatefulWidget {
  const NatalChartScreen({super.key});

  @override
  State<NatalChartScreen> createState() => _NatalChartScreenState();
}

class _NatalChartScreenState extends State<NatalChartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Natal Chart Screen'),
      ),
      body: const Center(
        child: Text(
          'Natal Chart Screen - Work in Progress',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
