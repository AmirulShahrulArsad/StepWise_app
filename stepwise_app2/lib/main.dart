import 'package:flutter/material.dart';
import 'pages/home_page.dart';
import 'pages/login_page.dart';
import 'pages/register_page.dart';
import 'pages/student/student_dashboard.dart';
import 'pages/student/study_page.dart';
import 'pages/student/record_page.dart';
import 'pages/student/progress_page.dart';
import 'pages/lecturer/lecturer_dashboard.dart';
import 'pages/lecturer/upload_material_page.dart';
import 'pages/lecturer/student_progress_page.dart';
import 'pages/notifications_page.dart';

void main() {
  runApp(const MyApp());
}

// Time-based gradient colors helper
class TimeBasedColors {
  static List<Color> getGradientColors() {
    final hour = DateTime.now().hour;
    
    // Morning (6 AM - 12 PM): Dark burgundy + Gold
    if (hour >= 6 && hour < 12) {
      return [
        Color(0xFF4A0E0E), // Dark burgundy
        Color(0xFF6B1515), // Medium burgundy
        Color(0xFF8B4513), // Brown
        Color(0xFFB8860B), // Dark golden
        Color(0xFFDAA520), // Goldenrod
      ];
    }
    // Evening (6 PM - 12 AM): Dark burgundy + Red/Purple
    else if (hour >= 18 || hour < 6) {
      return [
        Color(0xFF2D0A1F), // Very dark purple
        Color(0xFF4A0E0E), // Dark burgundy
        Color(0xFF6B1515), // Medium burgundy
        Color(0xFF8B1538), // Dark red
        Color(0xFF6B2D5C), // Purple
      ];
    }
    // Afternoon (12 PM - 6 PM): Dark burgundy + Green/Purple
    else {
      return [
        Color(0xFF1A2F1A), // Dark green
        Color(0xFF2D4A2D), // Forest green
        Color(0xFF4A0E0E), // Dark burgundy
        Color(0xFF6B1515), // Medium burgundy
        Color(0xFF5C2D6B), // Purple
      ];
    }
  }

  static Color getPrimaryColor() {
    final hour = DateTime.now().hour;
    if (hour >= 6 && hour < 12) {
      return Color(0xFFDAA520); // Gold
    } else if (hour >= 18 || hour < 6) {
      return Color(0xFF8B1538); // Red
    } else {
      return Color(0xFF5C2D6B); // Purple
    }
  }

  static Color getAccentColor() {
    final hour = DateTime.now().hour;
    if (hour >= 6 && hour < 12) {
      return Color(0xFFFFD700); // Bright gold
    } else if (hour >= 18 || hour < 6) {
      return Color(0xFFDC143C); // Crimson
    } else {
      return Color(0xFF9370DB); // Medium purple
    }
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StepWise App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        
        // Color Scheme
        colorScheme: ColorScheme.dark(
          primary: TimeBasedColors.getPrimaryColor(),
          secondary: TimeBasedColors.getAccentColor(),
          surface: Color(0xFF1A0A0A),
          error: Color(0xFFCF6679),
        ),
        
        // Scaffold Background
        scaffoldBackgroundColor: Color(0xFF0D0606),
        
        // AppBar Theme
        appBarTheme: AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Color(0xFFDAA520),
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Color(0xFFDAA520),
            letterSpacing: 1.2,
            fontFamily: 'serif',
          ),
        ),

        // Card Theme
        cardTheme: CardThemeData(
  elevation: 2,
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(16),
  ),
  clipBehavior: Clip.antiAlias,
),


        // Elevated Button Theme
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 6,
            backgroundColor: TimeBasedColors.getPrimaryColor(),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
        ),

        // Outlined Button Theme
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: TimeBasedColors.getAccentColor(),
            side: BorderSide(
              color: TimeBasedColors.getAccentColor(),
              width: 2,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
        ),

        // Text Button Theme
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: TimeBasedColors.getAccentColor(),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ),

        // Input Decoration Theme
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Color(0xFF2D1515),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color(0xFFDAA520).withOpacity(0.5)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color(0xFFDAA520).withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color(0xFFDAA520), width: 2),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide(color: Color(0xFFCF6679), width: 1.5),
          ),
          labelStyle: TextStyle(
            color: Color(0xFFDAA520).withOpacity(0.8),
            fontWeight: FontWeight.w500,
          ),
          hintStyle: TextStyle(
            color: Colors.white.withOpacity(0.4),
          ),
          prefixIconColor: Color(0xFFDAA520),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        ),

        // Icon Theme
        iconTheme: IconThemeData(
          color: Color(0xFFDAA520),
          size: 24,
        ),

        // Text Theme
        textTheme: TextTheme(
          headlineLarge: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Color(0xFFDAA520),
            letterSpacing: 1,
            fontFamily: 'serif',
          ),
          headlineMedium: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color(0xFFDAA520),
            letterSpacing: 0.5,
            fontFamily: 'serif',
          ),
          headlineSmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color(0xFFDAA520),
            fontFamily: 'serif',
          ),
          titleLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
          titleMedium: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.white.withOpacity(0.9),
          ),
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
            color: Colors.white.withOpacity(0.85),
          ),
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: Colors.white.withOpacity(0.7),
          ),
        ),

        // Divider Theme
        dividerTheme: DividerThemeData(
          color: Color(0xFFDAA520).withOpacity(0.2),
          thickness: 1,
        ),

        // Bottom Navigation Bar Theme
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1A0A0A),
          selectedItemColor: Color(0xFFDAA520),
          unselectedItemColor: Colors.white.withOpacity(0.5),
          selectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
          unselectedLabelStyle: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
          ),
          type: BottomNavigationBarType.fixed,
          elevation: 16,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/login': (context) => LoginPage(),
        '/register': (context) => RegisterPage(),

        // Student Routes
        '/student/dashboard': (context) => StudentDashboard(),
        '/student/study': (context) => StudyPage(),
        '/student/record': (context) => RecordPage(),
        '/student/progress': (context) => ProgressPage(),
        
        // Lecturer Routes
        '/lecturer/dashboard': (context) => const LecturerDashboard(),
        '/lecturer/upload': (context) => const UploadMaterialPage(),
        '/lecturer/student_progress': (context) => const StudentProgressPage(),

        // Notifications
        '/notifications': (context) => const NotificationsPage(),
      },
    );
  }
}