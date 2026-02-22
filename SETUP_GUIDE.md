# Truck Adda Website - Setup Guide

## Quick Start

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run on Web (Chrome)
```bash
flutter run -d chrome
```

### 3. Build for Production
```bash
flutter build web --release
```

The production build will be in the `build/web` directory.

## Customization Guide

### Updating Restaurant Information

#### Contact Details
Edit `lib/widgets/footer_section.dart`:
- Address
- Phone number
- Email
- Operating hours

#### Menu Items
Edit `lib/widgets/menu_section.dart`:
- Add/remove dishes
- Update descriptions
- Change images (use your own URLs)

#### Branch Information
Edit `lib/widgets/branches_section.dart`:
- Update locations
- Modify hours
- Change specialties

### Changing Colors

Edit `lib/theme/app_theme.dart` to modify the color scheme:

```dart
static const Color primaryRed = Color(0xFFE63946);
static const Color accentBlue = Color(0xFF457B9D);
static const Color accentYellow = Color(0xFFF4A261);
static const Color accentGreen = Color(0xFF2A9D8F);
```

### Adding Real Images

Replace the placeholder Unsplash URLs with your own images:

1. Add images to `assets/images/` folder
2. Update `pubspec.yaml` if needed
3. Replace URLs in widget files:
   - `lib/widgets/hero_section.dart` - Hero background
   - `lib/widgets/menu_section.dart` - Dish photos
   - `lib/widgets/gallery_section.dart` - Gallery images

Example:
```dart
// Before
Image.network('https://images.unsplash.com/photo-...')

// After
Image.asset('assets/images/your-image.jpg')
```

### Modifying Truck Art Patterns

Edit `lib/widgets/truck_art_pattern.dart` to customize:
- Border patterns
- Decorative elements
- Color gradients

## Responsive Breakpoints

The website adapts to different screen sizes:
- **Desktop**: > 768px width
- **Mobile**: < 768px width

Modify breakpoints in individual widget files as needed.

## Typography

The website uses three font families:
- **Playfair Display**: Elegant headings
- **Inter**: Body text and UI
- **Poppins**: Accent text

These are loaded via Google Fonts automatically.

## Deployment Options

### Firebase Hosting
```bash
flutter build web --release
firebase init hosting
firebase deploy
```

### Netlify
1. Build: `flutter build web --release`
2. Drag `build/web` folder to Netlify

### GitHub Pages
1. Build: `flutter build web --release --base-href "/repository-name/"`
2. Push `build/web` contents to `gh-pages` branch

## Performance Tips

1. **Optimize Images**: Compress images before adding
2. **Lazy Loading**: Images load as needed
3. **Caching**: Network images are cached automatically
4. **Minification**: Production build is automatically minified

## Browser Support

- Chrome (recommended)
- Firefox
- Safari
- Edge

## Troubleshooting

### Images not loading
- Check internet connection for Unsplash images
- Verify asset paths if using local images
- Ensure CORS is configured for external images

### Fonts not displaying
- Check internet connection (Google Fonts)
- Clear browser cache
- Verify pubspec.yaml configuration

### Build errors
```bash
flutter clean
flutter pub get
flutter run -d chrome
```

## Next Steps

1. Replace all placeholder images with actual restaurant photos
2. Update all text content with accurate information
3. Add real contact information and social media links
4. Test on multiple devices and browsers
5. Optimize images for web performance
6. Set up analytics (Google Analytics, etc.)
7. Configure SEO metadata
8. Deploy to production hosting

## Support

For Flutter-specific issues, visit:
- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Web Guide](https://docs.flutter.dev/platform-integration/web)

## Notes

- The website uses placeholder images from Unsplash
- All content is customizable through widget files
- Responsive design works on all screen sizes
- Smooth animations enhance user experience
- Clean, minimal code structure for easy maintenance
