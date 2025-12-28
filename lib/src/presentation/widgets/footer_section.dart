import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0A0A0F),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            const Color(0xFF0A0A0F),
            const Color(0xFF050507),
          ],
        ),
      ),
      child: Column(
        children: [
          // Top subtle glow line
          Container(
            height: 1,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.transparent,
                  const Color(0xFF00D9FF).withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
          ),

          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 24 : 80,
              vertical: isMobile ? 80 : 120,
            ),
            child: Column(
              children: [
                // Main call to action
                Text(
                  "LET'S CREATE SOMETHING AMAZING",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: const Color(0xFF00D9FF),
                    fontSize: isMobile ? 22 : 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4,
                    height: 1.1,
                  ),
                ).animate().fadeIn(duration: 800.ms),

                const SizedBox(height: 16),

                Text(
                  "Open for freelance • collaborations • interesting projects",
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: isMobile ? 14 : 16,
                    fontWeight: FontWeight.w400,
                    letterSpacing: 1.5,
                  ),
                ).animate().fadeIn(delay: 300.ms, duration: 800.ms),

                const SizedBox(height: 48),

                // Email - most prominent element
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () =>
                        launchUrl(Uri.parse("mailto:anushkasgnr@gmail.com")),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 20,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF00D9FF).withOpacity(0.4),
                          width: 1.5,
                        ),
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF00D9FF).withOpacity(0.08),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.mail_outline_rounded,
                            color: Color(0xFF00D9FF),
                            size: 24,
                          ),
                          const SizedBox(width: 16),
                          Text(
                            "anushkasgnr@gmail.com",
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: isMobile ? 20 : 28,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ).animate().scale(duration: 900.ms, curve: Curves.easeOutCubic),

                const SizedBox(height: 60),

                // Social links - more stylish
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 32,
                  runSpacing: 20,
                  children: [
                    _buildSocialButton(
                      icon: Icons.code,
                      label: "LinkedIn",
                      url: "https://linkedin.com/in/anushkagupta65",
                    ),
                    _buildSocialButton(
                      icon: Icons.code,
                      label: "GitHub",
                      url: "https://github.com/anushkagupta65",
                    ),
                    _buildSocialButton(
                      icon: Icons.mail_outline_rounded,
                      label: "Email",
                      url: "mailto:anushkasgnr@gmail.com",
                    ),
                  ],
                ).animate().fadeIn(delay: 500.ms, duration: 800.ms),

                const SizedBox(height: 80),

                // Copyright with subtle effect
                Text(
                  "© ${DateTime.now().year} Anushka Gupta • Built with Flutter & lots of ☕",
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.45),
                    fontSize: 13,
                    letterSpacing: 0.8,
                  ),
                ).animate().fadeIn(delay: 700.ms),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required String label,
    required String url,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => launchUrl(Uri.parse(url)),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            border: Border.all(
              color: Colors.white.withOpacity(0.15),
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: const Color(0xFF00D9FF),
                size: 20,
              ),
              const SizedBox(width: 10),
              Text(
                label,
                style: GoogleFonts.inter(
                  color: Colors.white.withOpacity(0.85),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
