import 'package:flutter/material.dart';

class TimeBasedColors {
  static List<Color> getGradientColors() {
    final hour = DateTime.now().hour;
    
    if (hour >= 6 && hour < 12) {
      return [
        Color(0xFF4A0E0E),
        Color(0xFF6B1515),
        Color(0xFF8B4513),
        Color(0xFFB8860B),
        Color(0xFFDAA520),
      ];
    } else if (hour >= 18 || hour < 6) {
      return [
        Color(0xFF2D0A1F),
        Color(0xFF4A0E0E),
        Color(0xFF6B1515),
        Color(0xFF8B1538),
        Color(0xFF6B2D5C),
      ];
    } else {
      return [
        Color(0xFF1A2F1A),
        Color(0xFF2D4A2D),
        Color(0xFF4A0E0E),
        Color(0xFF6B1515),
        Color(0xFF5C2D6B),
      ];
    }
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: TimeBasedColors.getGradientColors(),
            stops: [0.0, 0.25, 0.5, 0.75, 1.0],
          ),
        ),
        child: Stack(
          children: [
            // Songket Pattern Overlay
            Positioned.fill(
              child: Opacity(
                opacity: 0.15,
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://i.imgur.com/your-songket-pattern.png', // Replace with actual uploaded songket
                      ),
                      repeat: ImageRepeat.repeat,
                      opacity: 0.3,
                    ),
                  ),
                ),
              ),
            ),

            // Main Content
            SafeArea(
              child: Column(
                children: [
                  // Top Bar with Settings
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Color(0xFFDAA520).withOpacity(0.5),
                              width: 1.5,
                            ),
                          ),
                          child: IconButton(
                            icon: Icon(Icons.settings, color: Color(0xFFDAA520), size: 26),
                            onPressed: () {},
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Main Content Area
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(height: 40),

                          // Logo Container with Traditional Border
                          Container(
                            padding: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.4),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(
                                color: Color(0xFFDAA520),
                                width: 3,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFDAA520).withOpacity(0.3),
                                  blurRadius: 30,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Container(
                              width: 180,
                              height: 180,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              padding: EdgeInsets.all(20),
                              child: Image.asset(
                                'assets/images/logo.png', // Replace with actual logo
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          SizedBox(height: 50),

                          // Welcome Text with Traditional Styling
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Color(0xFFDAA520).withOpacity(0.4),
                                width: 1.5,
                              ),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  "StepWise",
                                  style: TextStyle(
                                    fontSize: 42,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFDAA520),
                                    letterSpacing: 2,
                                    fontFamily: 'serif',
                                    shadows: [
                                      Shadow(
                                        color: Colors.black.withOpacity(0.5),
                                        offset: Offset(2, 2),
                                        blurRadius: 4,
                                      ),
                                    ],
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                SizedBox(height: 12),
                                Container(
                                  height: 2,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent,
                                        Color(0xFFDAA520),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(height: 12),
                                Text(
                                  "Your Personalized Learning Journey",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white.withOpacity(0.9),
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 1,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 60),

                          // Login Button with Traditional Styling
                          Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: LinearGradient(
                                colors: [
                                  Color(0xFFDAA520),
                                  Color(0xFFFFD700),
                                  Color(0xFFDAA520),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFDAA520).withOpacity(0.5),
                                  blurRadius: 20,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () => Navigator.pushNamed(context, '/login'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: Text(
                                "LOGIN",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 3,
                                  color: Color(0xFF2D0A1F),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 20),

                          // Register Button with Traditional Styling
                          Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                color: Color(0xFFDAA520),
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Color(0xFFDAA520).withOpacity(0.3),
                                  blurRadius: 15,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: OutlinedButton(
                              onPressed: () => Navigator.pushNamed(context, '/register'),
                              style: OutlinedButton.styleFrom(
                                side: BorderSide.none,
                                backgroundColor: Colors.black.withOpacity(0.2),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(15),
                                ),
                              ),
                              child: Text(
                                "REGISTER",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 3,
                                  color: Color(0xFFDAA520),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 50),

                          // Feature Icons with Traditional Frame
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildFeatureIcon(Icons.menu_book_rounded, "Study"),
                              _buildFeatureIcon(Icons.mic_rounded, "Record"),
                              _buildFeatureIcon(Icons.insights_rounded, "Progress"),
                            ],
                          ),

                          SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),

                  // Traditional Footer
                  Container(
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: Color(0xFFDAA520).withOpacity(0.3),
                          width: 1,
                        ),
                      ),
                    ),
                    child: Text(
                      "© 2024 StepWise • Powered by Tradition",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 12,
                        letterSpacing: 1,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.3),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Color(0xFFDAA520).withOpacity(0.4),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFDAA520),
                  Color(0xFFFFD700),
                ],
              ),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFFDAA520).withOpacity(0.4),
                  blurRadius: 10,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: Color(0xFF2D0A1F),
              size: 30,
            ),
          ),
          SizedBox(height: 10),
          Text(
            label,
            style: TextStyle(
              color: Color(0xFFDAA520),
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
    );
  }
}