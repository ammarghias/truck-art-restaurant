import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'truck_art_decorations.dart';

class MenuSection extends StatelessWidget {
  const MenuSection({super.key});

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
      decoration: BoxDecoration(
        color: AppTheme.lightCream,
        border: Border(
          top: BorderSide(width: 12, color: Colors.transparent),
          bottom: BorderSide(width: 12, color: Colors.transparent),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 60),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isMobile) const SizedBox(width: 20),
              Flexible(
                child: Text(
                  'Our Signature Dishes',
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
          
          Container(
            width: 200,
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryRed,
                  AppTheme.accentYellow,
                  AppTheme.accentGreen,
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 10),
          
          Text(
            'A celebration of Pakistani culinary heritage',
            style: GoogleFonts.inter(
              fontSize: isMobile ? 14 : 18,
              fontWeight: FontWeight.w400,
              color: AppTheme.darkText.withOpacity(0.7),
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 80),
          
          // Menu Items Grid
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Wrap(
              spacing: 40,
              runSpacing: 60,
              alignment: WrapAlignment.center,
              children: const [
                _MenuItem(
                  name: 'Bihari Boti',
                  description: 'Succulent chicken breast marinated in aromatic spices, charcoal grilled to perfection',
                  category: 'Starters',
                  imageUrl: 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=600',
                ),
                _MenuItem(
                  name: 'Mutton Karahi',
                  description: 'Tender lamb cooked in a traditional wok with tomatoes, ginger, and green chilies',
                  category: 'Main Course',
                  imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600',
                ),
                _MenuItem(
                  name: 'Chicken Tikka',
                  description: 'Marinated chicken pieces grilled over charcoal, served with mint chutney',
                  category: 'Starters',
                  imageUrl: 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=600',
                ),
                _MenuItem(
                  name: 'Beef Nihari',
                  description: 'Slow-cooked beef in a rich, aromatic gravy with traditional spices',
                  category: 'Main Course',
                  imageUrl: 'https://images.unsplash.com/photo-1574484284002-952d92456975?w=600',
                ),
                _MenuItem(
                  name: 'Seekh Kebab',
                  description: 'Minced meat kebabs infused with herbs and spices, grilled to perfection',
                  category: 'Starters',
                  imageUrl: 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?w=600',
                ),
                _MenuItem(
                  name: 'Chicken Biryani',
                  description: 'Fragrant basmati rice layered with spiced chicken and aromatic herbs',
                  category: 'Rice',
                  imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=600',
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 80),
          
          // CTA Button
          MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 50,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppTheme.primaryRed, width: 2),
                ),
                child: Text(
                  'VIEW FULL MENU',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.primaryRed,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuItem extends StatefulWidget {
  final String name;
  final String description;
  final String category;
  final String imageUrl;
  
  const _MenuItem({
    required this.name,
    required this.description,
    required this.category,
    required this.imageUrl,
  });

  @override
  State<_MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<_MenuItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Container(
        width: 350,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 280,
              width: 350,
              decoration: BoxDecoration(
                boxShadow: _isHovered
                    ? [
                        BoxShadow(
                          color: AppTheme.primaryRed.withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ]
                    : [],
              ),
              child: Stack(
                children: [
                  Image.network(
                    widget.imageUrl,
                    height: 280,
                    width: 350,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppTheme.lightGray,
                        child: const Center(
                          child: Icon(Icons.restaurant, size: 60),
                        ),
                      );
                    },
                  ),
                  
                  // Category Badge
                  Positioned(
                    top: 15,
                    left: 15,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 8,
                      ),
                      color: AppTheme.primaryRed,
                      child: Text(
                        widget.category.toUpperCase(),
                        style: GoogleFonts.inter(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Name
            Text(
              widget.name,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: AppTheme.darkText,
              ),
            ),
            
            const SizedBox(height: 10),
            
            // Description
            Text(
              widget.description,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppTheme.darkText.withOpacity(0.7),
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
