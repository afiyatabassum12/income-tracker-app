import 'package:flutter/material.dart';
import 'package:flutter_application_3/accountpage.dart';
import 'package:flutter_application_3/homepage.dart';
import 'package:flutter_application_3/auth/launch1.dart'; 
import 'package:flutter_application_3/auth/launch2.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Monyter App',
      debugShowCheckedModeBanner: false, // Hide the debug banner
      
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Define a custom color scheme to match the Figma design
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFF0D6EFD), // A vibrant blue
          secondary: const Color(0xFF5CB85C), // A light green for accents
          surface: const Color(0xFF2C2C2C), // Dark background for cards/sections
          background: const Color(0xFF1E1E1E), // Overall app background
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Colors.white,
          onBackground: Colors.white,
        ),
        fontFamily: 'Inter', // Assuming 'Inter' font is used in Figma
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontSize: 57, fontWeight: FontWeight.bold, color: Colors.white),
          displayMedium: TextStyle(fontSize: 45, fontWeight: FontWeight.bold, color: Colors.white),
          displaySmall: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
          headlineLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
          headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.white),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.white),
          titleSmall: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
          bodyLarge: TextStyle(fontSize: 16, color: Colors.white),
          bodyMedium: TextStyle(fontSize: 14, color: Colors.white70),
          bodySmall: TextStyle(fontSize: 12, color: Colors.white60),
          labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white),
          labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Colors.white),
          labelSmall: TextStyle(fontSize: 10, fontWeight: FontWeight.w500, color: Colors.white),
        ),
        // Customizing card theme for consistent look
        cardTheme: CardTheme(
          color: const Color(0xFF2C2C2C), // Dark grey for cards
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0), // Rounded corners for cards
          ),
          elevation: 5,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        // Customizing app bar theme
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E), // Match overall background
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        // Customizing button themes
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0D6EFD), // Primary blue for buttons
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12), // Rounded corners for buttons
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Colors.white70, // Lighter color for text buttons
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const Launch1Screen(),
        '/launch2': (context) => const Launch2Screen(),
        '/home': (context) => const HomePage(),
        '/account': (context) => const AccountPage(),
      },
    );
  }
}