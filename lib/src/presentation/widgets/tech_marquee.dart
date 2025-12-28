import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class TechMarquee extends StatefulWidget {
  const TechMarquee({super.key});

  @override
  State<TechMarquee> createState() => _TechMarqueeState();
}

class _TechMarqueeState extends State<TechMarquee> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
  }

  void _startAutoScroll() {
    if (_scrollController.hasClients) {
      _scrollController
          .animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(seconds: 30),
        curve: Curves.linear,
      )
          .then((_) {
        _scrollController.jumpTo(0);
        _startAutoScroll();
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tech = [
      "FLUTTER",
      "DART",
      "FIREBASE",
      "ANDROID",
      "IOS",
      "RESPONSIVENESS",
      "ANDROID TV",
      "MULTILINGUAL",
      "PAYMENT GATEWAYS",
      "GOOGLE MAPS API",
      "LOCAL DATABASE",
      "AUTHENTICATION",
      "CLEAN ARCHITECTURE",
      "REST API",
      "STATE MANAGEMENT",
      "GIT/GITHUB",
      "APP DEPLOYMENT",
    ];

    // Duplicate items for seamless loop
    final duplicatedTech = [...tech, ...tech, ...tech];

    return Container(
      height: 80,
      decoration: BoxDecoration(
        border: Border.symmetric(
          horizontal: BorderSide(color: Colors.white.withOpacity(0.2)),
        ),
        color: Colors.black.withOpacity(0.6),
      ),
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: duplicatedTech.length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 30),
            child: Center(
              child: Text(
                duplicatedTech[index],
                style: GoogleFonts.inter(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.9),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                ),
              ),
            ),
          );
        },
      ),
    ).animate().fadeIn(duration: 600.ms);
  }
}
