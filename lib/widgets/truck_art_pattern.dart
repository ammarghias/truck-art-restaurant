import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TruckArtPattern extends StatelessWidget {
  final double height;
  
  TruckArtPattern({
    super.key,
    this.height = 60,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryRed,
            AppTheme.accentYellow,
            AppTheme.accentBlue,
            AppTheme.accentGreen,
            AppTheme.primaryRed,
          ],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: CustomPaint(
        painter: TruckArtPainter(),
      ),
    );
  }
}

class TruckArtPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw decorative zigzag pattern
    final path = Path();
    final segmentWidth = size.width / 20;
    
    for (int i = 0; i < 20; i++) {
      final x = i * segmentWidth;
      if (i % 2 == 0) {
        path.moveTo(x, 0);
        path.lineTo(x + segmentWidth / 2, size.height / 2);
        path.lineTo(x + segmentWidth, 0);
      } else {
        path.moveTo(x, size.height);
        path.lineTo(x + segmentWidth / 2, size.height / 2);
        path.lineTo(x + segmentWidth, size.height);
      }
    }
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Decorative Truck Art Border Widget
class TruckArtBorder extends StatelessWidget {
  final Widget child;
  final double borderWidth;
  
  TruckArtBorder({
    super.key,
    required this.child,
    this.borderWidth = 4,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: borderWidth,
          color: AppTheme.accentYellow,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: borderWidth / 2,
            color: AppTheme.primaryRed,
          ),
        ),
        child: child,
      ),
    );
  }
}
