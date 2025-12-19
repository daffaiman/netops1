import 'package:flutter/material.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// ================= BACKGROUND GRADIENT =================
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0D47A1), // Navy deep
                  Color(0xFF1976D2), // Medium blue
                  Color(0xFF42A5F5), // Light blue at bottom
                ],
              ),
            ),
          ),

          /// ================= BACKGROUND GLOW CIRCLES =================
          _glowCircle(size: 220, top: -40, left: -60, opacity: .16),
          _glowCircle(size: 160, bottom: 120, right: -40, opacity: .08),
          _glowCircle(size: 260, bottom: -30, left: -80, opacity: .10),

          /// ================= MAIN UI =================
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 20),
              child: Column(
                children: [
                  const Spacer(),

                  /// LOGO WITH SHADOW + SOFT BORDER
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 40,
                          spreadRadius: 1,
                          offset: const Offset(0, 10),
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(.20),
                        )
                      ],
                    ),
                    child: Image.asset(
                      'assets/images/puskonet.png',
                      height: 96,
                      fit: BoxFit.cover,
                    ),
                  ),

                  const SizedBox(height: 42),

                  /// TITLE
                  Text(
                    "Kelola Jaringan\nLebih Efisien",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      letterSpacing: .5,
                      height: 1.25,
                      shadows: [
                        Shadow(
                          blurRadius: 12,
                          // ignore: deprecated_member_use
                          color: Colors.black.withOpacity(.30),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  /// SUBTITLE
                  Text(
                    "Pantau performa, distribusi tugas lapangan,\ndan selesaikan tiket gangguan dalam satu aplikasi.",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15.5,
                      // ignore: deprecated_member_use
                      color: Colors.white.withOpacity(.92),
                      height: 1.45,
                    ),
                  ),

                  const Spacer(),

                  /// ELEVATED BUTTON | Much cleaner, smoother
                  SizedBox(
                    height: 56,
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF0D47A1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                        elevation: 6,
                        // ignore: deprecated_member_use
                        shadowColor: Colors.black.withOpacity(.3),
                      ),
                      child: const Text(
                        "MASUK SEKARANG",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          letterSpacing: .6,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// =====================================================
  ///  Glow decoration function biar background lebih hidup
  /// =====================================================
  Widget _glowCircle({
    double size = 200,
    double? top,
    double? bottom,
    double? left,
    double? right,
    double opacity = .1,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          // ignore: deprecated_member_use
          color: Colors.white.withOpacity(opacity),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.white.withOpacity(opacity),
              blurRadius: 120,
              spreadRadius: 30,
            ),
          ],
        ),
      ),
    );
  }
}
