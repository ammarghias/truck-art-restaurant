import 'package:flutter/material.dart';

class NavigationProvider extends ChangeNotifier {
  int _currentSection = 0;
  bool _isMenuOpen = false;

  int get currentSection => _currentSection;
  bool get isMenuOpen => _isMenuOpen;

  void setSection(int index) {
    _currentSection = index;
    notifyListeners();
  }

  void toggleMenu() {
    _isMenuOpen = !_isMenuOpen;
    notifyListeners();
  }

  void closeMenu() {
    _isMenuOpen = false;
    notifyListeners();
  }
}
