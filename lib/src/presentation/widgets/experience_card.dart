import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ExperienceCard extends StatefulWidget {
  final String role;
  final String company;
  final DateTime startDate;
  final DateTime? endDate; // null = present
  final String desc;
  final String img;

  const ExperienceCard({
    super.key,
    required this.role,
    required this.company,
    required this.startDate,
    this.endDate,
    required this.desc,
    required this.img,
  });

  @override
  State<ExperienceCard> createState() => _ExperienceCardState();
}

class _ExperienceCardState extends State<ExperienceCard> {
  bool _isHovered = false;

  String _calculateDuration() {
    final end = widget.endDate ?? DateTime.now();

    int months = 0;
    int years = 0;

    DateTime current = widget.startDate;

    while (current.isBefore(end)) {
      current = DateTime(current.year, current.month + 1, current.day);
      months++;

      if (months >= 12) {
        years++;
        months -= 12;
      }
    }

    // Adjust if we overshot by a few days
    if (current.isAfter(end)) {
      months--;
      if (months < 0) {
        years--;
        months = 11;
      }
    }

    final parts = <String>[];

    if (years > 0) {
      parts.add('$years ${years == 1 ? "year" : "years"}');
    }
    if (months > 0) {
      parts.add('$months ${months == 1 ? "month" : "months"}');
    }

    String duration = parts.isEmpty ? '< 1 month' : parts.join(' ');

    // For current job we usually show + sign
    if (widget.endDate == null && parts.isNotEmpty) {
      duration = '$duration+';
    }

    return duration;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    final durationText = _calculateDuration();

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        margin: const EdgeInsets.only(bottom: 30),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white.withOpacity(0.02),
          border: Border.all(
            color: _isHovered
                ? const Color(0xFF00D9FF).withOpacity(0.5)
                : Colors.white.withOpacity(0.1),
            width: _isHovered ? 1.5 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: const Color(0xFF00D9FF).withOpacity(0.15),
                    blurRadius: 20,
                    spreadRadius: 2,
                  )
                ]
              : null,
        ),
        transform: Matrix4.identity()
          ..scale(_isHovered ? 1.01 : 1.0)
          ..translate(0.0, _isHovered ? -5.0 : 0.0),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (!isMobile)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 320,
                  height: 320,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(widget.img),
                      fit: BoxFit.cover,
                      opacity: _isHovered ? 0.6 : 0.5,
                    ),
                  ),
                ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Date + Duration line
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.baseline,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Text(
                            "${_formatMonthYear(widget.startDate)} - "
                            "${widget.endDate == null ? 'Present' : _formatMonthYear(widget.endDate!)}",
                            style: GoogleFonts.inter(
                              color: const Color(0xFF00D9FF),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '($durationText)',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF00D9FF).withOpacity(0.85),
                              fontSize: 12.5, // ← slightly smaller
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        widget.role,
                        style: GoogleFonts.inter(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        widget.company,
                        style: GoogleFonts.inter(
                          fontSize: 20,
                          color: Colors.white.withOpacity(0.8),
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        widget.desc,
                        style: GoogleFonts.inter(
                          color: Colors.white.withOpacity(0.6),
                          height: 1.7,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().moveY(begin: 30, end: 0).fadeIn();
  }

  String _formatMonthYear(DateTime date) {
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return '${months[date.month - 1]} ${date.year}';
  }
}
