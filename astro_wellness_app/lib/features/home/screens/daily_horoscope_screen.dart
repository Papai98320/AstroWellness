import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DailyHoroscopeScreen extends StatefulWidget {
  const DailyHoroscopeScreen({super.key});

  @override
  State<DailyHoroscopeScreen> createState() => _DailyHoroscopeScreenState();
}

class _DailyHoroscopeScreenState extends State<DailyHoroscopeScreen> {
  // ---------------------------------------------------------
  // PASTE YOUR ACTUAL GEMINI API KEY HERE
  // ---------------------------------------------------------
  static const apiKey = "AIzaSyCaCeOCwcbo9z4_A8KjQaYf1mFhzPc7UkE";

  final String _apiUrl = 
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey";

  String _horoscopeText = "Consulting the stars...";
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _generateDailyHoroscope();
  }

  Future<void> _generateDailyHoroscope() async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) return;

      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (!doc.exists) return;

      final data = doc.data() as Map<String, dynamic>;
      final name = data['name'] ?? 'User';
      final dob = data['birthDateTime']?.toDate().toString() ?? 'Unknown';
      final place = data['birthPlace'] ?? 'Unknown';

      final prompt = """
      Generate a short, uplifting Daily Horoscope for today (${DateTime.now().toString().split(' ')[0]}).
      User Details: Name: $name, Birth Date: $dob, Birth Place: $place.
      Focus on: Career, Health, and Luck. Keep it under 80 words. Mystical, premium tone.
      """;

      final requestBody = jsonEncode({
        "contents": [{"parts": [{"text": prompt}]}]
      });

      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: requestBody,
      );

      if (response.statusCode == 200) {
        final jsonResponse = jsonDecode(response.body);
        final aiText = jsonResponse['candidates'][0]['content']['parts'][0]['text'];
        
        if (mounted) {
          setState(() {
            _horoscopeText = aiText;
            _isLoading = false;
          });
        }
      } else {
        setState(() {
          _horoscopeText = "The stars are cloudy. Try again later.";
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _horoscopeText = "Failed to connect to the cosmos.";
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("DAILY FORECAST", 
          style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold, letterSpacing: 2)),
      ),
      body: Stack(
        children: [
          const _CosmicBackground(),
          SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: _GlassCard(
                  child: Padding(
                    padding: const EdgeInsets.all(32.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.auto_awesome, size: 60, color: Colors.amber)
                            .animate(onPlay: (c) => c.repeat())
                            .shimmer(duration: 2.seconds),
                        const SizedBox(height: 24),
                        Text(
                          "Your Astral Guidance",
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 24, 
                            fontWeight: FontWeight.bold, 
                            color: Colors.white
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(height: 1, width: 100, color: Colors.amber.withOpacity(0.3)),
                        const SizedBox(height: 30),
                        _isLoading 
                            ? const CircularProgressIndicator(color: Colors.amber)
                            : SingleChildScrollView(
                                child: Text(
                                  _horoscopeText,
                                  style: GoogleFonts.poppins(
                                    fontSize: 16, 
                                    height: 1.6, 
                                    color: Colors.white.withOpacity(0.8)
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ).animate().fadeIn(duration: 1.seconds),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassCard extends StatelessWidget {
  final Widget child;
  const _GlassCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(32),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: child,
        ),
      ),
    );
  }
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