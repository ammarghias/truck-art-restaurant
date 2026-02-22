import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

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
          Text(
            'What Our Guests Say',
            style: GoogleFonts.playfairDisplay(
              fontSize: isMobile ? 36 : 56,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkText,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 20),
          
          Text(
            'Authentic flavors, memorable experiences',
            style: GoogleFonts.inter(
              fontSize: isMobile ? 14 : 18,
              fontWeight: FontWeight.w400,
              color: AppTheme.darkText.withValues(alpha: 0.7),
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 80),
          
          // Testimonials Grid
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Wrap(
              spacing: 40,
              runSpacing: 40,
              alignment: WrapAlignment.center,
              children: const [
                _TestimonialCard(
                  name: 'Sarah Ahmed',
                  location: 'Dubai',
                  rating: 5,
                  review: 'The most authentic Pakistani food I\'ve had outside of Pakistan! The Bihari Boti is absolutely divine, and the atmosphere with truck art decorations is so unique and welcoming.',
                ),
                _TestimonialCard(
                  name: 'Mohammed Khan',
                  location: 'Abu Dhabi',
                  rating: 5,
                  review: 'Living in Jumeirah, this place is on our doorstep and we\'re so lucky! Really authentic tasty food with a great varied menu. The staff are very welcoming and service is brilliant.',
                ),
                _TestimonialCard(
                  name: 'Fatima Ali',
                  location: 'Sharjah',
                  rating: 5,
                  review: 'The service was impeccable, and the staff went above and beyond to ensure a memorable dining experience. Each dish was a culinary masterpiece, bursting with flavors that delighted our palates.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TestimonialCard extends StatefulWidget {
  final String name;
  final String location;
  final int rating;
  final String review;
  
  const _TestimonialCard({
    required this.name,
    required this.location,
    required this.rating,
    required this.review,
  });

  @override
  State<_TestimonialCard> createState() => _TestimonialCardState();
}

class _TestimonialCardState extends State<_TestimonialCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 360,
        padding: const EdgeInsets.all(35),
        decoration: BoxDecoration(
          color: _isHovered ? AppTheme.lightCream : Colors.white,
          border: Border.all(
            color: _isHovered 
                ? AppTheme.accentYellow 
                : AppTheme.darkText.withValues(alpha: 0.1),
            width: 2,
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: AppTheme.accentYellow.withValues(alpha: 0.2),
                    blurRadius: 30,
                    offset: const Offset(0, 15),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stars
            Row(
              children: List.generate(
                5,
                (index) => Icon(
                  index < widget.rating ? Icons.star : Icons.star_border,
                  color: AppTheme.accentYellow,
                  size: 20,
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Review Text
            Text(
              '"${widget.review}"',
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w400,
                color: AppTheme.darkText.withValues(alpha: 0.8),
                height: 1.7,
                fontStyle: FontStyle.italic,
              ),
            ),
            
            const SizedBox(height: 25),
            
            // Divider
            Container(
              height: 2,
              width: 40,
              color: AppTheme.primaryRed,
            ),
            
            const SizedBox(height: 20),
            
            // Name
            Text(
              widget.name,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.darkText,
              ),
            ),
            
            const SizedBox(height: 5),
            
            // Location
            Text(
              widget.location,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppTheme.darkText.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
