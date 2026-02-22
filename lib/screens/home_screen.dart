import 'package:flutter/material.dart';
import '../widgets/navigation_bar.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/stats_section.dart';
import '../widgets/menu_section.dart';
import '../widgets/branches_section.dart';
import '../widgets/testimonials_section.dart';
import '../widgets/gallery_section.dart';
import '../widgets/reservation_section.dart';
import '../widgets/footer_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  
  // Section keys for navigation
  final GlobalKey _heroKey = GlobalKey();
  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _menuKey = GlobalKey();
  final GlobalKey _branchesKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(key: _heroKey),
                AboutSection(key: _aboutKey),
                const StatsSection(),
                MenuSection(key: _menuKey),
                BranchesSection(key: _branchesKey),
                const TestimonialsSection(),
                const GallerySection(),
                ReservationSection(key: _contactKey),
                const FooterSection(),
              ],
            ),
          ),
          CustomNavigationBar(
            scrollController: _scrollController,
            onNavigate: _scrollToSection,
            heroKey: _heroKey,
            aboutKey: _aboutKey,
            menuKey: _menuKey,
            branchesKey: _branchesKey,
            contactKey: _contactKey,
          ),
        ],
      ),
    );
  }
}
