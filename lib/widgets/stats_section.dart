import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class StatsSection extends StatelessWidget {
  const StatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;
    
    return Container(
      width: size.width,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 80,
        vertical: isMobile ? 60 : 80,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppTheme.primaryRed,
            AppTheme.deepRed,
          ],
        ),
      ),
      child: Wrap(
        spacing: 60,
        runSpacing: 40,
        alignment: WrapAlignment.center,
        children: const [
          _StatItem(
            number: '8+',
            label: 'Years of Excellence',
            icon: Icons.celebration_outlined,
          ),
          _StatItem(
            number: '50K+',
            label: 'Happy Customers',
            icon: Icons.people_outline,
          ),
          _StatItem(
            number: '100+',
            label: 'Authentic Dishes',
            icon: Icons.restaurant_menu,
          ),
          _StatItem(
            number: '3',
            label: 'Locations in UAE',
            icon: Icons.location_on_outlined,
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatefulWidget {
  final String number;
  final String label;
  final IconData icon;
  
  const _StatItem({
    required this.number,
    required this.label,
    required this.icon,
  });

  @override
  State<_StatItem> createState() => _StatItemState();
}

class _StatItemState extends State<_StatItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 200,
        child: Column(
          children: [
            // Icon
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: _isHovered 
                    ? Colors.white 
                    : Colors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                widget.icon,
                size: 40,
                color: _isHovered ? AppTheme.primaryRed : Colors.white,
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Number
            Text(
              widget.number,
              style: GoogleFonts.playfairDisplay(
                fontSize: 48,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 10),
            
            // Label
            Text(
              widget.label,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.9),
                letterSpacing: 0.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
