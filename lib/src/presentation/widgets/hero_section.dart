import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class HeroSection extends StatelessWidget {
  final bool isMobile;
  final Size size;

  const HeroSection({
    super.key,
    required this.isMobile,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size.height,
      width: double.infinity,
      child: Stack(
        children: [
          // Abstract blue shapes background (Visuvate style)
          Positioned.fill(
            child: CustomPaint(
              painter: AbstractShapesPainter(),
            ),
          ),

          // Main content
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 60),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // === MAIN NAME WITH GRADIENT ===
                  ShaderMask(
                    shaderCallback: (Rect bounds) {
                      return const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Colors.white,
                          Color(0xFF00D9FF),
                        ],
                        stops: [0.0, 1.0],
                      ).createShader(bounds);
                    },
                    blendMode: BlendMode.srcIn,
                    child: Text(
                      "ANUSHKA GUPTA",
                      style: GoogleFonts.inter(
                        fontSize: isMobile ? 64 : 120,
                        fontWeight: FontWeight.w700,
                        color: Colors.white, // Base color required for gradient
                        letterSpacing: -3,
                        height: 1.0,
                      ),
                    ),
                  )
                      .animate()
                      .fadeIn(duration: 1000.ms)
                      .slideY(begin: 0.3, end: 0),

                  const SizedBox(height: 60),

                  // Subtitle
                  Text(
                    "Flutter Developer with hands-on experience in building scalable mobile applications.\nPassionate about clean UI, performance optimization, and real-world problem solving.",
                    style: GoogleFonts.inter(
                      fontSize: isMobile ? 16 : 20,
                      color: Colors.white.withOpacity(0.7),
                      height: 1.6,
                    ),
                  ).animate().fadeIn(delay: 600.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 50),

                  // CTA Buttons
                  Row(
                    children: [
                      _buildCTAButton(
                        "Get in touch",
                        Icons.arrow_forward,
                        () => launchUrl(
                            Uri.parse("mailto:anushkasgnr@gmail.com")),
                        isPrimary: true,
                        isMobile: isMobile,
                      ),
                      const SizedBox(width: 20),
                      _buildCTAButton(
                        "See my work",
                        Icons.work_outline,
                        () {
                          // Scroll to projects
                        },
                        isPrimary: false,
                        isMobile: isMobile,
                      ),
                    ],
                  ).animate().fadeIn(delay: 800.ms).slideY(begin: 0.2, end: 0),

                  const SizedBox(height: 60),

                  // Social links
                  _buildSocialRow().animate().fadeIn(delay: 1000.ms),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCTAButton(
    String text,
    IconData icon,
    VoidCallback onTap, {
    required bool isPrimary,
    required bool isMobile,
  }) {
    return Material(
      color: isPrimary ? const Color(0xFF00D9FF) : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 28,
            vertical: isMobile ? 14 : 18,
          ),
          decoration: BoxDecoration(
            color: isPrimary ? null : Colors.white.withOpacity(0.05),
            border: isPrimary
                ? null
                : Border.all(color: Colors.white.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text,
                style: GoogleFonts.inter(
                  fontSize: isMobile ? 14 : 16,
                  fontWeight: FontWeight.w600,
                  color: isPrimary ? Colors.black : Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                icon,
                size: isMobile ? 18 : 20,
                color: isPrimary ? Colors.black : Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialRow() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _socialButton(Icons.alternate_email, "mailto:anushkasgnr@gmail.com"),
        _socialButton(Icons.link, "https://linkedin.com/in/anushkagupta65"),
        _socialButton(Icons.code, "https://github.com/anushkagupta65"),
      ],
    );
  }

  Widget _socialButton(IconData icon, String url) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          onTap: () => launchUrl(Uri.parse(url)),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: const Color(0xFF00D9FF), size: 20),
          ),
        ),
      ),
    );
  }
}

class AbstractShapesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF00D9FF).withOpacity(0.1)
      ..style = PaintingStyle.fill;

    // Abstract blue shapes
    final path1 = Path()
      ..moveTo(size.width * 0.8, size.height * 0.2)
      ..quadraticBezierTo(
        size.width * 0.9,
        size.height * 0.1,
        size.width * 0.95,
        size.height * 0.3,
      )
      ..quadraticBezierTo(
        size.width * 0.85,
        size.height * 0.4,
        size.width * 0.8,
        size.height * 0.2,
      );
    canvas.drawPath(path1, paint);

    final path2 = Path()
      ..moveTo(size.width * 0.1, size.height * 0.7)
      ..quadraticBezierTo(
        size.width * 0.05,
        size.height * 0.6,
        size.width * 0.15,
        size.height * 0.8,
      )
      ..quadraticBezierTo(
        size.width * 0.2,
        size.height * 0.75,
        size.width * 0.1,
        size.height * 0.7,
      );
    canvas.drawPath(path2, paint);

    // Additional abstract lines
    final linePaint = Paint()
      ..color = const Color(0xFF00D9FF).withOpacity(0.05)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      Offset(size.width * 0.2, size.height * 0.3),
      Offset(size.width * 0.8, size.height * 0.7),
      linePaint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
