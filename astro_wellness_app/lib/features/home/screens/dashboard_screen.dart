import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  // Strict Professional Palette
  static const Color electricBlue = Color(0xFF00E5FF);
  static const Color actionBlue = Color(0xFF3D5AFE);
  static const Color matteBlack = Color(0xFF000000);
  static const Color surfaceBlack = Color(0xFF121212);

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: matteBlack,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'ASTRO DASHBOARD',
          style: GoogleFonts.poppins(
            color: electricBlue,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            fontSize: 22,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.white70),
            onPressed: () => FirebaseAuth.instance.signOut(),
          ),
          const SizedBox(width: 10),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: FloatingActionButton.extended(
          onPressed: () => context.push('/ai-chat'),
          backgroundColor: electricBlue,
          elevation: 10,
          icon: const Icon(Icons.auto_awesome, color: matteBlack, size: 22),
          label: Text(
            "ASK AI",
            style: GoogleFonts.poppins(
              color: matteBlack,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
        ),
      ).animate().scale(delay: 400.ms, curve: Curves.easeOut),
      body: Stack(
        children: [
          Container(color: matteBlack),
          StreamBuilder<DocumentSnapshot>(
            stream: FirebaseFirestore.instance.collection('users').doc(user?.uid).snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator(color: electricBlue));
              }
              
              if (!snapshot.hasData || !snapshot.data!.exists) {
                return Center(child: ElevatedButton(onPressed: () => context.push('/onboarding'), child: const Text("Complete Profile")));
              }

              final data = snapshot.data!.data() as Map<String, dynamic>;
              final String name = data['name'] ?? 'Seeker';
              final String location = data['birthPlace'] ?? 'Cosmos';

              return SafeArea(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      const SizedBox(height: 20),
                      const Icon(Icons.auto_awesome, color: Colors.white, size: 65)
                          .animate(onPlay: (c) => c.repeat()).shimmer(duration: 3.seconds),
                      const SizedBox(height: 15),
                      Text(
                        "Welcome, $name",
                        style: GoogleFonts.poppins(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text("Suggested for you", style: GoogleFonts.poppins(color: Colors.white60, fontSize: 16)),
                      const SizedBox(height: 30),
                      
                      // HERO LOCATION CARD
                      _PremiumCard(
                        borderColor: electricBlue,
                        child: Padding(
                          padding: const EdgeInsets.all(22),
                          child: Row(
                            children: [
                              const Icon(Icons.location_on, color: electricBlue, size: 20),
                              const SizedBox(width: 12),
                              Text("Current Realm", style: GoogleFonts.poppins(color: Colors.white54, fontSize: 14)),
                              const Spacer(),
                              Expanded(
                                flex: 2,
                                child: Text(
                                  location,
                                  textAlign: TextAlign.end,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.poppins(color: electricBlue, fontWeight: FontWeight.bold),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      
                      const SizedBox(height: 25),
                      
                      // GRID MENU
                      GridView.count(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        crossAxisCount: 2,
                        crossAxisSpacing: 18,
                        mainAxisSpacing: 18,
                        childAspectRatio: 0.82,
                        children: [
                          _buildPremiumBtn(context, "Daily\nHoroscope", Icons.wb_sunny_rounded, () => context.push('/daily-horoscope')),
                          _buildPremiumBtn(context, "Natal\nChart", Icons.show_chart_rounded, () => context.push('/natal-chart')),
                          // NEW BIRTH CHART BLOCK ADDED HERE
                          _buildPremiumBtn(
                            context, 
                            "Birth Chart\nJanam Kundli", 
                            Icons.auto_awesome_mosaic_rounded, 
                            () => context.push('/birth-chart-input')
                          ),
                          _buildPremiumBtn(context, "Edit\nProfile", Icons.edit_note_rounded, () => context.push('/edit-profile')),
                          _buildPremiumBtn(context, "Match\nMaking", Icons.favorite_rounded, () {}),
                        ],
                      ),
                      const SizedBox(height: 120),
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

  Widget _buildPremiumBtn(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return _PremiumCard(
      borderColor: electricBlue.withOpacity(0.4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 42),
            const SizedBox(height: 15),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15),
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 8),
              decoration: BoxDecoration(
                color: actionBlue,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text("Follow", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class _PremiumCard extends StatelessWidget {
  final Widget child;
  final Color borderColor;
  const _PremiumCard({required this.child, required this.borderColor});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E), 
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: child,
    );
  }
}