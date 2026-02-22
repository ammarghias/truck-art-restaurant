import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'truck_art_decorations.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;
    
    return Column(
      children: [
        // Decorative Truck Art Border (colorful gradient)
        Container(
          height: 35,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppTheme.primaryRed,
                AppTheme.accentYellow,
                AppTheme.accentGreen,
                AppTheme.accentBlue,
                AppTheme.primaryRed,
              ],
            ),
          ),
        ),
        
        Container(
          width: size.width,
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 80,
            vertical: isMobile ? 60 : 80,
          ),
          color: AppTheme.darkText,
          child: Column(
            children: [
              // Main Footer Content
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1400),
                child: Wrap(
                  spacing: 60,
                  runSpacing: 40,
                  alignment: WrapAlignment.spaceBetween,
                  children: [
                    // Brand Column
                    SizedBox(
                      width: isMobile ? double.infinity : 300,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TRUCK ADDA',
                            style: GoogleFonts.poppins(
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Bringing the authentic flavors of Pakistan to Dubai since 2016. Experience the warmth of desi hospitality and the richness of traditional cuisine.',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white.withOpacity(0.7),
                              height: 1.7,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Contact Column
                    SizedBox(
                      width: isMobile ? double.infinity : 250,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CONTACT',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 20),
                          _FooterLink(
                            icon: Icons.location_on_outlined,
                            text: 'D94 2nd of December Street\nJumeirah Road, Dubai, UAE',
                          ),
                          const SizedBox(height: 15),
                          _FooterLink(
                            icon: Icons.phone_outlined,
                            text: '+971 4 339 0062',
                          ),
                          const SizedBox(height: 15),
                          _FooterLink(
                            icon: Icons.email_outlined,
                            text: 'info@truckadda.ae',
                          ),
                        ],
                      ),
                    ),
                    
                    // Hours Column
                    SizedBox(
                      width: isMobile ? double.infinity : 250,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'HOURS',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Open Daily',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.accentYellow,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '10:30 AM - 03:00 AM',
                            style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.white.withOpacity(0.7),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Dine-in • Takeaway • Delivery',
                            style: GoogleFonts.inter(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Colors.white.withOpacity(0.5),
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 60),
              
              // Social Media
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SocialIcon(icon: Icons.facebook),
                  const SizedBox(width: 20),
                  _SocialIcon(icon: Icons.camera_alt),
                  const SizedBox(width: 20),
                  _SocialIcon(icon: Icons.phone_android),
                ],
              ),
              
              const SizedBox(height: 60),
              
              // Divider
              Container(
                height: 1,
                color: Colors.white.withOpacity(0.1),
              ),
              
              const SizedBox(height: 30),
              
              // Copyright
              Text(
                '© 2026 Truck Adda. All rights reserved.',
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.5),
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: 10),
              
              Text(
                'Crafted with passion for authentic Pakistani cuisine',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withOpacity(0.3),
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _FooterLink extends StatelessWidget {
  final IconData icon;
  final String text;
  
  const _FooterLink({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 18,
          color: AppTheme.accentYellow,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: Colors.white.withOpacity(0.7),
              height: 1.6,
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialIcon extends StatefulWidget {
  final IconData icon;
  
  const _SocialIcon({required this.icon});

  @override
  State<_SocialIcon> createState() => _SocialIconState();
}

class _SocialIconState extends State<_SocialIcon> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.primaryRed : Colors.white.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(
          widget.icon,
          size: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}
