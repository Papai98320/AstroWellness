import 'package:flutter/material.dart';

class ReportResultScreen extends StatefulWidget {
  const ReportResultScreen({super.key});

  @override
  State<ReportResultScreen> createState() => _ReportResultScreenState();
}

class _ReportResultScreenState extends State<ReportResultScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Report Result Screen'),
      ),
      body: const Center(
        child: Text(
          'Report Result Screen - Work in Progress',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
