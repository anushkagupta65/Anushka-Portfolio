import 'package:flutter/material.dart';
import '../widgets/tech_background.dart';
import '../widgets/top_nav.dart';
import '../widgets/hero_section.dart';
import '../widgets/tech_marquee.dart';
import '../widgets/section_header.dart';
import '../widgets/experience_card.dart';
import '../widgets/project_card.dart';
import '../widgets/education_card.dart';
import '../widgets/services_section.dart';
import '../widgets/footer_section.dart';

class UltraPortfolio extends StatefulWidget {
  const UltraPortfolio({super.key});

  @override
  State<UltraPortfolio> createState() => _UltraPortfolioState();
}

class _UltraPortfolioState extends State<UltraPortfolio> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 900;

    return Scaffold(
      backgroundColor: const Color(0xFF000000),
      body: Stack(
        children: [
          const TechBackground(),
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(size: size, isMobile: isMobile),
                const SizedBox(height: 40),
                const TechMarquee(),
                const SizedBox(height: 80),
                const SectionHeader(title: "01. Work Experience"),
                _buildExperienceList(isMobile),
                const SizedBox(height: 80),
                const SectionHeader(title: "02. Featured Projects"),
                _buildProjectGrid(isMobile),
                const SizedBox(height: 80),
                const SectionHeader(title: "03. Education"),
                _buildEducation(isMobile),
                const SizedBox(height: 80),
                const ServicesSection(),
                const SizedBox(height: 100),
                const FooterSection(),
              ],
            ),
          ),
          if (!isMobile) const TopNav(),
        ],
      ),
    );
  }

  Widget _buildExperienceList(bool isMobile) {
    return Padding(
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 100),
        child: Column(
          children: [
            ExperienceCard(
              role: "Flutter Developer",
              company: "Codenia Technologies Llp, Noida IN",
              startDate: DateTime(2025, 2, 1),
              desc:
                  "• Developed and maintained multiple cross-platform (including Android TV) mobile apps using Flutter for service booking, media streaming and more.\n• Integrated Firebase, REST APIs, and Google Maps for real-time data, authentication, and location tracking\n• Managed end-to-end app deployment for Android and iOS, ensuring performance, usability, and platform compliance.",
              img:
                  "https://images.unsplash.com/photo-1542831371-29b0f74f9713?auto=format&fit=crop&q=80&w=800",
            ),
            ExperienceCard(
              role: "Flutter Developer",
              company: "Liberin Technologies, Noida",
              startDate: DateTime(2024, 7, 1),
              endDate: DateTime(2025, 2, 28),
              desc:
                  "• Crafted responsive UI with optimized performance for seamless experience\n• Built authentication, state management, and integrated databases efficiently\n• Incorporated third-party libraries to enhance application functionality",
              img:
                  "https://images.unsplash.com/photo-1555066931-4365d14bab8c?auto=format&fit=crop&q=80&w=800",
            ),
          ],
        ));
  }

  Widget _buildProjectGrid(bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 100),
      child: GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: isMobile ? 1 : 3,
        childAspectRatio: 1.4,
        crossAxisSpacing: 24,
        mainAxisSpacing: 24,
        children: const [
          ProjectCard(
            title: "VideosAlarm",
            tag: "OTT Platform/ Android • iOS • Android TV",
            index: "01",
            imagePath: "assets/images/binge_watch.jpg",
          ),
          ProjectCard(
            title: "MapGo",
            tag: "NAVIGATION",
            index: "02",
            imagePath: "assets/images/maps.jpg",
          ),
          ProjectCard(
            title: "Stayly",
            tag: "LIFESTYLE",
            index: "03",
            imagePath: "assets/images/hotel.jpg",
          ),
          ProjectCard(
            title: "FitMatrix",
            tag: "Health Tech",
            index: "04",
            imagePath: "assets/images/3581158.jpg",
          ),
        ],
      ),
    );
  }

  Widget _buildEducation(bool isMobile) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 20 : 100),
      child: Wrap(
        spacing: 24,
        runSpacing: 24,
        alignment: WrapAlignment.center,
        children: const [
          EducationCard(
            title: "BTech Computer Science",
            sub: "Amity University",
            score: "GPA: 8.44",
          ),
          EducationCard(
            title: "High School",
            sub: "Luv Kush School",
            score: "79.2%",
          ),
        ],
      ),
    );
  }
}
