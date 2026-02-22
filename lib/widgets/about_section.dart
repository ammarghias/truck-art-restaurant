import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'truck_art_decorations.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;
    
    return Container(
      width: size.width,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 80 : 120,
      ),
      color: Colors.white,
      child: Column(
        children: [
          // Section Title
          Text(
            'What is Truck Adda?',
            style: GoogleFonts.playfairDisplay(
              fontSize: isMobile ? 36 : 56,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkText,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 40),
          
          // Decorative divider with colored line
          Container(
            width: 250,
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryRed,
                  AppTheme.accentYellow,
                  AppTheme.accentGreen,
                  AppTheme.accentBlue,
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 60),
          
          // Content
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: Column(
              children: [
                Text(
                  'Truck Adda brings the vibrant flavors of Pakistan to the heart of Dubai. Inspired by the colorful truck art that adorns Pakistani highways, our restaurant celebrates the rich culinary heritage of desi cuisine.',
                  style: GoogleFonts.inter(
                    fontSize: isMobile ? 16 : 20,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.darkText,
                    height: 1.8,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 30),
                
                Text(
                  'Located on Jumeirah Road, we serve authentic Pakistani dishes prepared with traditional recipes and the finest ingredients. From succulent Bihari Boti to aromatic Karahi, every dish tells a story of Pakistan\'s diverse culinary landscape.',
                  style: GoogleFonts.inter(
                    fontSize: isMobile ? 16 : 20,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.darkText,
                    height: 1.8,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: 30),
                
                Text(
                  'Our journey began with a simple vision: to create a space where the warmth of Pakistani hospitality meets the elegance of fine dining. Today, Truck Adda stands as a testament to our commitment to authenticity, quality, and the celebration of our cultural heritage.',
                  style: GoogleFonts.inter(
                    fontSize: isMobile ? 16 : 20,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.darkText,
                    height: 1.8,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 80),
          
          // Features Grid
          Wrap(
            spacing: 40,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: [
              _FeatureCard(
                icon: Icons.restaurant_menu,
                title: 'Authentic Recipes',
                description: 'Traditional Pakistani dishes prepared with generations-old recipes',
              ),
              _FeatureCard(
                icon: Icons.local_fire_department,
                title: 'Charcoal Grilled',
                description: 'Perfectly grilled meats with authentic smoky flavors',
              ),
              _FeatureCard(
                icon: Icons.star,
                title: 'Premium Quality',
                description: 'Only the finest ingredients for an exceptional dining experience',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      padding: const EdgeInsets.all(30),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.lightCream,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 40,
              color: AppTheme.primaryRed,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkText,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: AppTheme.darkText.withOpacity(0.7),
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
