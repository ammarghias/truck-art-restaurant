import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'truck_art_decorations.dart';

class BranchesSection extends StatelessWidget {
  const BranchesSection({super.key});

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
          const SizedBox(height: 40),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isMobile) const SizedBox(width: 20),
              Flexible(
                child: Text(
                  'Our Family of Restaurants',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: isMobile ? 36 : 56,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.darkText,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              if (!isMobile) const SizedBox(width: 20),
            ],
          ),
          
          const SizedBox(height: 20),
          
          Text(
            'Three unique dining experiences, one commitment to excellence',
            style: GoogleFonts.inter(
              fontSize: isMobile ? 14 : 18,
              fontWeight: FontWeight.w400,
              color: AppTheme.darkText.withOpacity(0.7),
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 80),
          
          // Branches Grid
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Wrap(
              spacing: 40,
              runSpacing: 60,
              alignment: WrapAlignment.center,
              children: const [
                _BranchCard(
                  name: 'Truck Adda',
                  tagline: 'The Original',
                  description: 'Experience authentic Pakistani cuisine in a vibrant setting inspired by traditional truck art. Located on Jumeirah Road, Dubai.',
                  location: 'Jumeirah Road, Dubai',
                  hours: '10:30 AM - 03:00 AM',
                  specialty: 'Pakistani BBQ & Karahi',
                  accentColor: AppTheme.primaryRed,
                ),
                _BranchCard(
                  name: 'Khan Ji',
                  tagline: 'Traditional Excellence',
                  description: 'A refined dining experience celebrating the royal flavors of Mughlai and Pakistani cuisine with elegant ambiance.',
                  location: 'Dubai, UAE',
                  hours: '12:00 PM - 12:00 AM',
                  specialty: 'Mughlai & Traditional',
                  accentColor: AppTheme.accentBlue,
                ),
                _BranchCard(
                  name: 'W11 Cafe',
                  tagline: 'Modern Fusion',
                  description: 'A contemporary cafe blending Pakistani flavors with international cuisine, perfect for casual dining and coffee.',
                  location: 'Dubai, UAE',
                  hours: '08:00 AM - 11:00 PM',
                  specialty: 'Fusion & Cafe',
                  accentColor: AppTheme.accentGreen,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BranchCard extends StatefulWidget {
  final String name;
  final String tagline;
  final String description;
  final String location;
  final String hours;
  final String specialty;
  final Color accentColor;
  
  const _BranchCard({
    required this.name,
    required this.tagline,
    required this.description,
    required this.location,
    required this.hours,
    required this.specialty,
    required this.accentColor,
  });

  @override
  State<_BranchCard> createState() => _BranchCardState();
}

class _BranchCardState extends State<_BranchCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 360,
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.lightCream : Colors.white,
          border: Border.all(
            color: _isHovered ? widget.accentColor : AppTheme.lightGray,
            width: 2,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: widget.accentColor.withOpacity(0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Accent Line
            Container(
              width: 60,
              height: 4,
              color: widget.accentColor,
            ),
            
            const SizedBox(height: 30),
            
            // Name
            Text(
              widget.name,
              style: GoogleFonts.playfairDisplay(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: AppTheme.darkText,
              ),
            ),
            
            const SizedBox(height: 8),
            
            // Tagline
            Text(
              widget.tagline,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: widget.accentColor,
                letterSpacing: 1.5,
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Description
            Text(
              widget.description,
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppTheme.darkText.withOpacity(0.8),
                height: 1.7,
              ),
            ),
            
            const SizedBox(height: 30),
            
            // Details
            _DetailRow(
              icon: Icons.location_on_outlined,
              text: widget.location,
            ),
            const SizedBox(height: 12),
            _DetailRow(
              icon: Icons.access_time,
              text: widget.hours,
            ),
            const SizedBox(height: 12),
            _DetailRow(
              icon: Icons.restaurant,
              text: widget.specialty,
            ),
            
            const SizedBox(height: 30),
            
            // Visit Button
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 30,
                vertical: 15,
              ),
              decoration: BoxDecoration(
                color: widget.accentColor,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'VISIT',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 16,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;
  
  const _DetailRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: AppTheme.darkText.withOpacity(0.6),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: AppTheme.darkText.withOpacity(0.7),
            ),
          ),
        ),
      ],
    );
  }
}
