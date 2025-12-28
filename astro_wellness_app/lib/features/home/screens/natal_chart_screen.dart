import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class NatalChartScreen extends StatelessWidget {
  const NatalChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "NATAL CHART",
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
      body: Stack(
        children: [
          // Premium Cosmic Background
          const _CosmicBackground(),
          
          StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .doc(user?.uid)
                .snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: Colors.amber));
              }

              if (!snapshot.hasData || !snapshot.data!.exists) {
                return const Center(
                  child: Text("Please complete your profile in settings first."),
                );
              }

              final data = snapshot.data!.data() as Map<String, dynamic>;
              final Timestamp? dobTimestamp = data['birthDateTime'];
              final DateTime dob = dobTimestamp != null ? dobTimestamp.toDate() : DateTime.now();

              return SafeArea(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      // Visual Chart Representation (Animated)
                      const _NatalWheel()
                          .animate()
                          .rotate(duration: 20.seconds, end: 1)
                          .fadeIn(),
                      
                      const SizedBox(height: 40),

                      // Planetary Positions Header
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Planetary Positions",
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ).animate().slideX(begin: -0.2),

                      const SizedBox(height: 20),

                      // Dynamically Calculated Planet Cards
                      _buildPlanetCard("Sun", _calculateZodiac(dob, 0), "Core Essence", Icons.wb_sunny, Colors.orange),
                      _buildPlanetCard("Moon", _calculateZodiac(dob, 2), "Emotional Realm", Icons.dark_mode, Colors.white70),
                      _buildPlanetCard("Mars", _calculateZodiac(dob, 5), "Drive & Energy", Icons.local_fire_department, Colors.redAccent),
                      _buildPlanetCard("Jupiter", _calculateZodiac(dob, 8), "Expansion", Icons.auto_awesome, Colors.amberAccent),
                      
                      const SizedBox(height: 50),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // LOGIC: Simple Zodiac Calculation (Placeholder for Ephemeris Logic)
  String _calculateZodiac(DateTime date, int offset) {
    const signs = ["Aries", "Taurus", "Gemini", "Cancer", "Leo", "Virgo", "Libra", "Scorpio", "Sagittarius", "Capricorn", "Aquarius", "Pisces"];
    // This logic shifts based on birth month/day - simplified for UI output
    int index = (date.month + offset) % 12;
    return signs[index];
  }

  Widget _buildPlanetCard(String planet, String sign, String meaning, IconData icon, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(icon, color: color, size: 30),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(planet, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(meaning, style: const TextStyle(color: Colors.white38, fontSize: 12)),
                    ],
                  ),
                ),
                Text(
                  sign,
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ).animate().fadeIn().slideY(begin: 0.1);
  }
}

// --- VISUAL COMPONENTS ---

class _NatalWheel extends StatelessWidget {
  const _NatalWheel();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        height: 250,
        width: 250,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.amber.withOpacity(0.2), width: 2),
          gradient: RadialGradient(
            colors: [Colors.purple.withOpacity(0.2), Colors.transparent],
          ),
        ),
        child: CustomPaint(
          painter: _WheelPainter(),
          child: const Center(
            child: Icon(Icons.auto_fix_high, color: Colors.amber, size: 40),
          ),
        ),
      ),
    );
  }
}

class _WheelPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white10
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    for (var i = 0; i < 12; i++) {
      // Draw zodiac division lines
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CosmicBackground extends StatelessWidget {
  const _CosmicBackground();
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0F0C29), Color(0xFF302B63), Color(0xFF24243E)],
        ),
      ),
    );
  }
}