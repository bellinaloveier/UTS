import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; 
import 'package:uts/screen/onboarding_page.dart'; 
import 'package:uts/screen/login.dart'; 
import 'package:uts/screen/welcome_screen.dart'; 
import 'package:uts/screen/home.dart'; 
import 'routes.dart'; 

void main() {
  runApp(const UTSApp()); 
}

class UTSApp extends StatelessWidget {
  const UTSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( 
      title: 'UTS',
      debugShowCheckedModeBanner: false, 
      theme: ThemeData( 
        primaryColor: const Color(0xFF3DBD3D), 
        scaffoldBackgroundColor: Colors.white, 
        textTheme: GoogleFonts.poppinsTextTheme(), 
        elevatedButtonTheme: ElevatedButtonThemeData( 
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)), 
            minimumSize: const Size.fromHeight(48), 
          ),
        ),
      ),
      initialRoute: Routes.login, // Rute awal yang akan ditampilkan saat aplikasi pertama kali dibuka
      routes: { 
        '/': (context) => const OnboardingPage(), 
        Routes.welcome: (context) => const WelcomeScreen(), 
        Routes.home: (context) => const Home(), 
        Routes.login: (context) => const LoginScreen(),
      },
    );
  }
}