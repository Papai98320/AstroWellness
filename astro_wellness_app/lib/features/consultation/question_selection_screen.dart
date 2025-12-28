import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class QuestionSelectionScreen extends StatelessWidget {
  const QuestionSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color electricBlue = Color(0xFF00E5FF);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("SELECT CATEGORY", style: TextStyle(color: electricBlue)),
        backgroundColor: Colors.black,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildCategoryTile(context, "Career", Icons.work_outline, electricBlue),
          _buildCategoryTile(context, "Marriage", Icons.favorite_border, electricBlue),
          _buildCategoryTile(context, "Money", Icons.payments_outlined, electricBlue),
        ],
      ),
    );
  }

  Widget _buildCategoryTile(BuildContext context, String title, IconData icon, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => context.push('/ai-mapping'), // Navigates to mapping
      ),
    );
  }
}