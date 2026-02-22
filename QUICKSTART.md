# 🚀 Quick Start Guide - Truck Adda Website

## Get Running in 3 Steps

### 1️⃣ Install Dependencies
```bash
flutter pub get
```

### 2️⃣ Run the App
```bash
flutter run -d chrome
```

### 3️⃣ View in Browser
The app will automatically open in Chrome at `http://localhost:XXXX`

---

## 📦 What You Get

✅ **Complete Restaurant Website** with:
- Full-screen hero section
- About section with restaurant story
- Menu showcase with 6 signature dishes
- Three branch locations (Truck Adda, Khan Ji, W11 Cafe)
- Photo gallery
- Contact footer

✅ **Responsive Design** - Works on desktop, tablet, and mobile

✅ **Pakistani Truck Art Theme** - Vibrant colors with elegant white background

✅ **Smooth Animations** - Professional hover effects and transitions

---

## 🎨 Customization Quick Tips

### Change Colors
Edit `lib/theme/app_theme.dart`:
```dart
static const Color primaryRed = Color(0xFFE63946);
```

### Update Menu Items
Edit `lib/widgets/menu_section.dart`:
```dart
_MenuItem(
  name: 'Your Dish Name',
  description: 'Your description',
  category: 'Category',
  imageUrl: 'your-image-url',
),
```

### Modify Restaurant Info
Edit `lib/widgets/footer_section.dart` for contact details

---

## 🏗️ Build for Production

```bash
flutter build web --release
```

Output will be in `build/web/` - ready to deploy!

---

## 📚 Full Documentation

- `README.md` - Complete project overview
- `SETUP_GUIDE.md` - Detailed setup instructions
- `DESIGN_IMPROVEMENTS.md` - Design decisions and notes
- `PROJECT_SUMMARY.md` - Comprehensive project summary

---

## 🎯 Next Steps

1. ✏️ Replace placeholder images with actual restaurant photos
2. 📝 Update menu with real dishes and prices
3. 📞 Add actual contact information
4. 🌐 Deploy to your hosting platform
5. 📊 Add analytics tracking

---

## 💡 Tips

- Use high-resolution images (1920px+ for hero)
- Test on multiple devices and browsers
- Optimize images before adding them
- Keep the white background for elegance
- Use truck art colors as accents, not dominantly

---

## 🆘 Need Help?

Check the documentation files or Flutter's official docs:
- [Flutter Web Guide](https://docs.flutter.dev/platform-integration/web)
- [Flutter Documentation](https://docs.flutter.dev/)

---

**Happy Coding! 🎉**
