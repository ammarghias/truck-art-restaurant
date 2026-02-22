import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class CustomNavigationBar extends StatefulWidget {
  final ScrollController scrollController;
  final Function(GlobalKey) onNavigate;
  final GlobalKey heroKey;
  final GlobalKey aboutKey;
  final GlobalKey menuKey;
  final GlobalKey branchesKey;
  final GlobalKey contactKey;
  
  const CustomNavigationBar({
    super.key,
    required this.scrollController,
    required this.onNavigate,
    required this.heroKey,
    required this.aboutKey,
    required this.menuKey,
    required this.branchesKey,
    required this.contactKey,
  });

  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  bool _isScrolled = false;

  @override
  void initState() {
    super.initState();
    widget.scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (widget.scrollController.offset > 100 && !_isScrolled) {
      setState(() => _isScrolled = true);
    } else if (widget.scrollController.offset <= 100 && _isScrolled) {
      setState(() => _isScrolled = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        decoration: BoxDecoration(
          color: _isScrolled ? Colors.white : Colors.transparent,
          boxShadow: _isScrolled
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Logo
            Text(
              'TRUCK ADDA',
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: _isScrolled ? AppTheme.darkText : Colors.white,
                letterSpacing: 2,
              ),
            ),
            
            // Navigation Links
            if (MediaQuery.of(context).size.width > 768)
              Row(
                children: [
                  _NavLink(
                    text: 'HOME',
                    isScrolled: _isScrolled,
                    onTap: () => widget.onNavigate(widget.heroKey),
                  ),
                  const SizedBox(width: 40),
                  _NavLink(
                    text: 'ABOUT',
                    isScrolled: _isScrolled,
                    onTap: () => widget.onNavigate(widget.aboutKey),
                  ),
                  const SizedBox(width: 40),
                  _NavLink(
                    text: 'MENU',
                    isScrolled: _isScrolled,
                    onTap: () => widget.onNavigate(widget.menuKey),
                  ),
                  const SizedBox(width: 40),
                  _NavLink(
                    text: 'BRANCHES',
                    isScrolled: _isScrolled,
                    onTap: () => widget.onNavigate(widget.branchesKey),
                  ),
                  const SizedBox(width: 40),
                  _NavLink(
                    text: 'CONTACT',
                    isScrolled: _isScrolled,
                    onTap: () => widget.onNavigate(widget.contactKey),
                  ),
                ],
              )
            else
              IconButton(
                icon: Icon(
                  Icons.menu,
                  color: _isScrolled ? AppTheme.darkText : Colors.white,
                ),
                onPressed: () {},
              ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String text;
  final bool isScrolled;
  final VoidCallback onTap;

  const _NavLink({
    required this.text,
    required this.isScrolled,
    required this.onTap,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 200),
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.5,
            color: _isHovered
                ? AppTheme.primaryRed
                : (widget.isScrolled ? AppTheme.darkText : Colors.white),
          ),
          child: Text(widget.text),
        ),
      ),
    );
  }
}
