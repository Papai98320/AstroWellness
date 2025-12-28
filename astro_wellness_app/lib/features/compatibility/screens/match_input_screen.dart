import 'package:flutter/material.dart';

class MatchInputScreen extends StatefulWidget {
  const MatchInputScreen({super.key});

  @override
  State<MatchInputScreen> createState() => _MatchInputScreenState();
}

class _MatchInputScreenState extends State<MatchInputScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Input Screen'),
      ),
      body: const Center(
        child: Text(
          'Match Input Screen - Work in Progress',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
