import 'package:flutter/material.dart';
import '../../services/auth_service.dart';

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

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String _selectedRole = 'student';

  final AuthService _authService = AuthService();
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  void _register() async {
    if (_passwordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 12),
              Expanded(child: Text('Passwords do not match!')),
            ],
          ),
          backgroundColor: Color(0xFF8B4513),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Color(0xFFDAA520), width: 1),
          ),
        ),
      );
      return;
    }

    setState(() => _isLoading = true);

    bool success = await _authService.register(
      _emailController.text,
      _usernameController.text,
      _passwordController.text,
      _selectedRole,
    );

    setState(() => _isLoading = false);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle_outline, color: Colors.white),
              SizedBox(width: 12),
              Expanded(child: Text('Registration successful!')),
            ],
          ),
          backgroundColor: Color(0xFF2D4A2D),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Color(0xFFDAA520), width: 1),
          ),
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 12),
              Expanded(child: Text('Registration failed!')),
            ],
          ),
          backgroundColor: Color(0xFF8B1538),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: Color(0xFFDAA520), width: 1),
          ),
        ),
      );
    }
  }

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
                opacity: 0.1,
                child: Container(
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: NetworkImage(
                        'https://i.imgur.com/your-songket-pattern.png',
                      ),
                      repeat: ImageRepeat.repeat,
                      opacity: 0.2,
                    ),
                  ),
                ),
              ),
            ),

            SafeArea(
              child: Column(
                children: [
                  // Header with Back Button
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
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
                            icon: Icon(Icons.arrow_back, color: Color(0xFFDAA520)),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Register Form Card
                  Expanded(
                    child: Container(
                      margin: EdgeInsets.only(top: 20),
                      decoration: BoxDecoration(
                        color: Color(0xFF1A0A0A),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                        border: Border.all(
                          color: Color(0xFFDAA520).withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(32.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 10),

                            // Decorative Line
                            Center(
                              child: Container(
                                width: 60,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: Color(0xFFDAA520),
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),

                            SizedBox(height: 30),

                            // Title
                            Center(
                              child: Column(
                                children: [
                                  Text(
                                    'Create Account',
                                    style: TextStyle(
                                      fontSize: 36,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFDAA520),
                                      letterSpacing: 1.5,
                                      fontFamily: 'serif',
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  SizedBox(height: 12),
                                  Container(
                                    height: 2,
                                    width: 120,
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
                                    'Join StepWise and begin your journey',
                                    style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.white.withOpacity(0.7),
                                      letterSpacing: 0.5,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),

                            SizedBox(height: 32),

                            // Email Field
                            Text(
                              'EMAIL',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFDAA520),
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xFFDAA520).withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              child: TextField(
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                style: TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: 'Enter your email',
                                  prefixIcon: Icon(Icons.email_outlined, color: Color(0xFFDAA520)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                                ),
                              ),
                            ),

                            SizedBox(height: 20),

                            // Username Field
                            Text(
                              'USERNAME',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFDAA520),
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xFFDAA520).withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              child: TextField(
                                controller: _usernameController,
                                style: TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: 'Choose a username',
                                  prefixIcon: Icon(Icons.person_outline, color: Color(0xFFDAA520)),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                                ),
                              ),
                            ),

                            SizedBox(height: 20),

                            // Password Field
                            Text(
                              'PASSWORD',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFDAA520),
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xFFDAA520).withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              child: TextField(
                                controller: _passwordController,
                                obscureText: _obscurePassword,
                                style: TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: 'Create a password',
                                  prefixIcon: Icon(Icons.lock_outline, color: Color(0xFFDAA520)),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: Color(0xFFDAA520).withOpacity(0.7),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscurePassword = !_obscurePassword;
                                      });
                                    },
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                                ),
                              ),
                            ),

                            SizedBox(height: 20),

                            // Confirm Password Field
                            Text(
                              'CONFIRM PASSWORD',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFDAA520),
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 10),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xFFDAA520).withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              child: TextField(
                                controller: _confirmPasswordController,
                                obscureText: _obscureConfirmPassword,
                                style: TextStyle(color: Colors.white),
                                decoration: InputDecoration(
                                  hintText: 'Re-enter your password',
                                  prefixIcon: Icon(Icons.lock_outline, color: Color(0xFFDAA520)),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscureConfirmPassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: Color(0xFFDAA520).withOpacity(0.7),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscureConfirmPassword = !_obscureConfirmPassword;
                                      });
                                    },
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                                ),
                              ),
                            ),

                            SizedBox(height: 20),

                            // Role Selection
                            Text(
                              'I AM A',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFDAA520),
                                letterSpacing: 1.5,
                              ),
                            ),
                            SizedBox(height: 12),
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0xFF2D1515),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(
                                  color: Color(0xFFDAA520).withOpacity(0.3),
                                  width: 1.5,
                                ),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                              child: DropdownButton<String>(
                                value: _selectedRole,
                                isExpanded: true,
                                underline: SizedBox(),
                                dropdownColor: Color(0xFF2D1515),
                                icon: Icon(Icons.keyboard_arrow_down, color: Color(0xFFDAA520)),
                                items: const [
                                  DropdownMenuItem(
                                    value: 'student',
                                    child: Row(
                                      children: [
                                        Icon(Icons.school, size: 20, color: Color(0xFFDAA520)),
                                        SizedBox(width: 12),
                                        Text('Student', style: TextStyle(color: Colors.white)),
                                      ],
                                    ),
                                  ),
                                  DropdownMenuItem(
                                    value: 'lecturer',
                                    child: Row(
                                      children: [
                                        Icon(Icons.person, size: 20, color: Color(0xFFDAA520)),
                                        SizedBox(width: 12),
                                        Text('Lecturer', style: TextStyle(color: Colors.white)),
                                      ],
                                    ),
                                  ),
                                ],
                                onChanged: (value) {
                                  setState(() {
                                    if (value != null) _selectedRole = value;
                                  });
                                },
                              ),
                            ),

                            SizedBox(height: 40),

                            // Register Button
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
                                onPressed: _isLoading ? null : _register,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                child: _isLoading
                                    ? SizedBox(
                                        height: 24,
                                        width: 24,
                                        child: CircularProgressIndicator(
                                          color: Color(0xFF2D0A1F),
                                          strokeWidth: 3,
                                        ),
                                      )
                                    : Text(
                                        'CREATE ACCOUNT',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 3,
                                          color: Color(0xFF2D0A1F),
                                        ),
                                      ),
                              ),
                            ),

                            SizedBox(height: 30),

                            // Divider
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    color: Color(0xFFDAA520).withOpacity(0.3),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    'OR',
                                    style: TextStyle(
                                      color: Color(0xFFDAA520).withOpacity(0.6),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: Container(
                                    height: 1,
                                    color: Color(0xFFDAA520).withOpacity(0.3),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 30),

                            // Login Link
                            Center(
                              child: TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: RichText(
                                  text: TextSpan(
                                    text: "Already have an account? ",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.7),
                                      fontSize: 14,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: 'LOGIN',
                                        style: TextStyle(
                                          color: Color(0xFFDAA520),
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 1.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 20),
                          ],
                        ),
                      ),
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
}