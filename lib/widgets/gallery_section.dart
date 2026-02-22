import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class GallerySection extends StatelessWidget {
  const GallerySection({super.key});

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
      color: AppTheme.lightCream,
      child: Column(
        children: [
          Text(
            'Experience Truck Adda',
            style: GoogleFonts.playfairDisplay(
              fontSize: isMobile ? 36 : 56,
              fontWeight: FontWeight.w600,
              color: AppTheme.darkText,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 20),
          
          Text(
            'A visual journey through our culinary world',
            style: GoogleFonts.inter(
              fontSize: isMobile ? 14 : 18,
              fontWeight: FontWeight.w400,
              color: AppTheme.darkText.withOpacity(0.7),
              letterSpacing: 1,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 80),
          
          // Gallery Grid
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final crossAxisCount = constraints.maxWidth > 900 ? 3 : 2;
                
                return GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 20,
                  crossAxisSpacing: 20,
                  childAspectRatio: 1,
                  children: const [
                    _GalleryImage(
                      imageUrl: 'https://images.unsplash.com/photo-1585937421612-70a008356fbe?w=600',
                      caption: 'Signature Karahi',
                    ),
                    _GalleryImage(
                      imageUrl: 'https://images.unsplash.com/photo-1599487488170-d11ec9c172f0?w=600',
                      caption: 'Grilled Perfection',
                    ),
                    _GalleryImage(
                      imageUrl: 'https://images.unsplash.com/photo-1603894584373-5ac82b2ae398?w=600',
                      caption: 'Bihari Boti',
                    ),
                    _GalleryImage(
                      imageUrl: 'https://images.unsplash.com/photo-1574484284002-952d92456975?w=600',
                      caption: 'Traditional Nihari',
                    ),
                    _GalleryImage(
                      imageUrl: 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=600',
                      caption: 'Aromatic Biryani',
                    ),
                    _GalleryImage(
                      imageUrl: 'https://images.unsplash.com/photo-1529006557810-274b9b2fc783?w=600',
                      caption: 'Seekh Kebab',
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _GalleryImage extends StatefulWidget {
  final String imageUrl;
  final String caption;
  
  const _GalleryImage({
    required this.imageUrl,
    required this.caption,
  });

  @override
  State<_GalleryImage> createState() => _GalleryImageState();
}

class _GalleryImageState extends State<_GalleryImage> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ]
              : [],
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              widget.imageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: AppTheme.lightGray,
                  child: const Center(
                    child: Icon(Icons.image, size: 60),
                  ),
                );
              },
            ),
            
            // Overlay
            AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _isHovered ? 1 : 0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Text(
                      widget.caption,
                      style: GoogleFonts.poppins(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
