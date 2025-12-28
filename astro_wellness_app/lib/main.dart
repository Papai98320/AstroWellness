import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/router/app_router.dart'; 

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const AstroWellnessApp());
}

class AstroWellnessApp extends StatelessWidget {
  const AstroWellnessApp({super.key});

  static const Color electricBlue = Color(0xFF00E5FF);
  static const Color matteBlack = Color(0xFF000000);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Astro Wellness',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter, // Now correctly recognizes the variable from Step 1
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: matteBlack,
        primaryColor: electricBlue,
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
        colorScheme: ColorScheme.fromSeed(
          seedColor: electricBlue,
          brightness: Brightness.dark,
          surface: const Color(0xFF121212),
        ),
      ),
    );
  }
}