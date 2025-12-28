import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProjectCard extends StatefulWidget {
  final String title;
  final String tag;
  final String index;
  final String? imagePath; // Can be either network URL or asset path
  final bool isAsset; // Explicitly tell if it's an asset (recommended)

  const ProjectCard({
    super.key,
    required this.title,
    required this.tag,
    required this.index,
    this.imagePath,
    this.isAsset = false, // default = assume network
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final accentColor = const Color(0xFF00D9FF);

    final bool useAsset =
        widget.isAsset || (widget.imagePath?.startsWith('assets/') ?? false);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          color: const Color(0xFF0A0A0F),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _isHovered
                ? accentColor.withOpacity(0.6)
                : Colors.white.withOpacity(0.08),
            width: _isHovered ? 1.8 : 1,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: accentColor.withOpacity(0.25),
                    blurRadius: 30,
                    spreadRadius: 3,
                    offset: const Offset(0, 10),
                  ),
                  BoxShadow(
                    color: Colors.black.withOpacity(0.4),
                    blurRadius: 40,
                    offset: const Offset(0, 20),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Image Layer
              Positioned.fill(
                child: widget.imagePath != null
                    ? (useAsset
                        ? Image.asset(
                            widget.imagePath!,
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                            errorBuilder: (context, error, stackTrace) =>
                                _buildErrorPlaceholder(),
                          )
                        : Image.network(
                            widget.imagePath!,
                            fit: BoxFit.cover,
                            alignment: Alignment.topCenter,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return Container(
                                color: Colors.black.withOpacity(0.4),
                                child: const Center(
                                  child: SizedBox(
                                    width: 32,
                                    height: 32,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Color(0xFF00D9FF)),
                                    ),
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              // Optional: print for debugging
                              // print("Network image failed: ${widget.imagePath}");
                              return _buildErrorPlaceholder();
                            },
                          ))
                    : Container(
                        color: const Color(0xFF111119),
                        child: const Center(
                          child: Icon(
                            Icons.image_not_supported_outlined,
                            color: Colors.grey,
                            size: 60,
                          ),
                        ),
                      ),
              ),

              // Gradient Overlay (stronger when hovered)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.0, 0.42, 0.72, 1.0],
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        Colors.black.withOpacity(_isHovered ? 0.78 : 0.88),
                        Colors.black.withOpacity(_isHovered ? 0.94 : 0.98),
                      ],
                    ),
                  ),
                ),
              ),

              // Subtle hover accent glow
              if (_isHovered)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          accentColor.withOpacity(0.13),
                          Colors.transparent,
                          accentColor.withOpacity(0.06),
                        ],
                      ),
                    ),
                  ),
                ),

              // Content
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Big faint index
                    Align(
                      alignment: Alignment.topRight,
                      child: Text(
                        widget.index,
                        style: GoogleFonts.inter(
                          fontSize: 72,
                          fontWeight: FontWeight.w900,
                          height: 0.8,
                          color: Colors.white.withOpacity(0.04),
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Tag
                    Text(
                      widget.tag,
                      style: GoogleFonts.inter(
                        color: accentColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2.2,
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Title
                    Text(
                      widget.title,
                      style: GoogleFonts.inter(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.6,
                        height: 1.05,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: 20),

                    // Action row
                    Row(
                      children: [
                        Text(
                          "VIEW PROJECT",
                          style: GoogleFonts.inter(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 12,
                            letterSpacing: 1.8,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 10),
                        AnimatedRotation(
                          turns: _isHovered ? 0.25 : 0,
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOutCubic,
                          child: Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white.withOpacity(0.6),
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Minimal folder icon
              Positioned(
                top: 20,
                left: 24,
                child: Icon(
                  Icons.folder_open_rounded,
                  color: accentColor.withOpacity(0.9),
                  size: 28,
                ),
              ),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 700.ms).scale(
        begin: const Offset(0.94, 0.94),
        duration: 800.ms,
        curve: Curves.easeOutCubic);
  }

  Widget _buildErrorPlaceholder() {
    return Container(
      color: const Color(0xFF111119),
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.broken_image_rounded,
              color: Colors.grey,
              size: 48,
            ),
            SizedBox(height: 12),
            Text(
              "Image unavailable",
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
