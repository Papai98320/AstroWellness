import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const Color electricBlue = Color(0xFF00E5FF);
    
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("ASTRO DASHBOARD", 
          style: TextStyle(color: electricBlue, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
        backgroundColor: Colors.black,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildAuraHeader(electricBlue),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              childAspectRatio: 0.75,
              children: [
                _buildGridCard("Birth Chart Janam Kundli", Icons.grid_view_rounded, const Color(0xFF00E5FF), 
                  () => context.push('/birth-chart-input')), // Ensure this path matches the router
                _buildGridCard("Daily Horoscope", Icons.wb_sunny_outlined, electricBlue, 
                  () => context.push('/daily-horoscope')),
                _buildGridCard("Natal Chart", Icons.auto_awesome_mosaic, electricBlue, 
                  () => context.push('/birth-chart-input')),
                _buildGridCard("Compatibility", Icons.favorite_outline, electricBlue, 
                  () => context.push('/ask-question')),
                _buildGridCard("Edit Profile", Icons.person_outline, electricBlue, 
                  () => context.push('/edit-profile')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuraHeader(Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5)),
        color: const Color(0xFF121212),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Aura", style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const Text("Welcome, User", style: TextStyle(color: Colors.white, fontSize: 20)),
          const SizedBox(height: 4),
          const Text("Current Realm: Earth", style: TextStyle(color: Colors.white54, fontSize: 14)),
        ],
      ),
    );
  }

  Widget _buildGridCard(String title, IconData icon, Color color, VoidCallback onTap) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 45),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w500)),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3D5AFE),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 25),
            ),
            child: const Text("Follow", style: TextStyle(color: Colors.white, fontSize: 12)),
          )
        ],
      ),
    );
  }
}