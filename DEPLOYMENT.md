# Deployment Guide - Truck Adda Website

## 🚀 Pre-Deployment Checklist

### Content Updates
- [ ] Replace all placeholder images with actual restaurant photos
- [ ] Update menu items with real dishes and prices
- [ ] Add actual contact information (phone, email, address)
- [ ] Update operating hours if different
- [ ] Add real customer testimonials
- [ ] Update social media links
- [ ] Verify all branch information is accurate

### Technical Checks
- [ ] Run `flutter analyze` - No errors
- [ ] Run `flutter test` - All tests pass
- [ ] Test on Chrome, Firefox, Safari
- [ ] Test on mobile devices
- [ ] Test on tablets
- [ ] Verify all images load correctly
- [ ] Check form validation works
- [ ] Test all interactive elements

### Performance
- [ ] Optimize images (compress, resize)
- [ ] Remove unused assets
- [ ] Check loading speed
- [ ] Verify responsive design
- [ ] Test on slow connections

## 📦 Build for Production

### 1. Clean Build
```bash
flutter clean
flutter pub get
```

### 2. Build Web Release
```bash
flutter build web --release
```

This creates optimized files in `build/web/` directory.

### 3. Test Production Build Locally
```bash
# Install a simple HTTP server
npm install -g http-server

# Serve the build
cd build/web
http-server -p 8080
```

Visit `http://localhost:8080` to test.

## 🌐 Deployment Options

### Option 1: Firebase Hosting (Recommended)

#### Setup
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase in your project
firebase init hosting
```

#### Configuration
When prompted:
- Select "Use an existing project" or create new
- Set public directory to: `build/web`
- Configure as single-page app: `Yes`
- Set up automatic builds: `No`

#### Deploy
```bash
# Build and deploy
flutter build web --release
firebase deploy --only hosting
```

#### Custom Domain
1. Go to Firebase Console > Hosting
2. Click "Add custom domain"
3. Follow DNS configuration steps
4. Wait for SSL certificate (automatic)

**Cost**: Free tier includes 10GB storage, 360MB/day transfer

---

### Option 2: Netlify

#### Method A: Drag & Drop
1. Build: `flutter build web --release`
2. Go to [netlify.com](https://netlify.com)
3. Drag `build/web` folder to deploy area
4. Done!

#### Method B: Git Integration
1. Push code to GitHub
2. Connect repository to Netlify
3. Build settings:
   - Build command: `flutter build web --release`
   - Publish directory: `build/web`
4. Deploy

#### Custom Domain
1. Go to Domain settings
2. Add custom domain
3. Configure DNS records
4. SSL automatic

**Cost**: Free tier includes 100GB bandwidth/month

---

### Option 3: Vercel

#### Setup
```bash
# Install Vercel CLI
npm install -g vercel

# Login
vercel login
```

#### Deploy
```bash
# Build
flutter build web --release

# Deploy
cd build/web
vercel --prod
```

#### Custom Domain
1. Go to Vercel dashboard
2. Add domain in project settings
3. Configure DNS
4. SSL automatic

**Cost**: Free tier includes 100GB bandwidth/month

---

### Option 4: GitHub Pages

#### Setup
1. Create `gh-pages` branch
2. Build with base href:
```bash
flutter build web --release --base-href "/repository-name/"
```

#### Deploy
```bash
# Install gh-pages package
npm install -g gh-pages

# Deploy
gh-pages -d build/web
```

#### Custom Domain
1. Add `CNAME` file to `build/web` with your domain
2. Configure DNS A records to GitHub IPs
3. Enable HTTPS in repository settings

**Cost**: Free

---

### Option 5: AWS S3 + CloudFront

#### Setup S3 Bucket
```bash
# Create bucket
aws s3 mb s3://your-bucket-name

# Enable static website hosting
aws s3 website s3://your-bucket-name --index-document index.html
```

#### Upload Files
```bash
# Build
flutter build web --release

# Upload
aws s3 sync build/web s3://your-bucket-name --delete
```

#### CloudFront Distribution
1. Create CloudFront distribution
2. Set origin to S3 bucket
3. Configure SSL certificate
4. Set default root object: `index.html`

**Cost**: Pay as you go (very cheap for small sites)

---

### Option 6: DigitalOcean App Platform

#### Setup
1. Connect GitHub repository
2. Configure build:
   - Build command: `flutter build web --release`
   - Output directory: `build/web`
3. Deploy

**Cost**: $5/month for basic plan

---

## 🔧 Post-Deployment Setup

### 1. Configure SEO

Create `web/index.html` metadata:
```html
<meta name="description" content="Truck Adda - Authentic Pakistani cuisine in Dubai">
<meta name="keywords" content="Pakistani food, Dubai restaurant, Truck Adda">
<meta property="og:title" content="Truck Adda Restaurant">
<meta property="og:description" content="Authentic Pakistani cuisine">
<meta property="og:image" content="https://yoursite.com/og-image.jpg">
```

### 2. Add Analytics

#### Google Analytics
```html
<!-- Add to web/index.html before </head> -->
<script async src="https://www.googletagmanager.com/gtag/js?id=GA_MEASUREMENT_ID"></script>
<script>
  window.dataLayer = window.dataLayer || [];
  function gtag(){dataLayer.push(arguments);}
  gtag('js', new Date());
  gtag('config', 'GA_MEASUREMENT_ID');
</script>
```

### 3. Set Up Monitoring

- **Uptime Monitoring**: UptimeRobot (free)
- **Performance**: Google PageSpeed Insights
- **Error Tracking**: Sentry (optional)

### 4. Configure Email

For reservation form submissions:
- Set up EmailJS
- Or use Firebase Functions
- Or integrate with backend API

### 5. Social Media

Update footer links:
```dart
// In footer_section.dart
_SocialIcon(icon: Icons.facebook, url: 'https://facebook.com/truckadda'),
_SocialIcon(icon: Icons.camera_alt, url: 'https://instagram.com/truckadda'),
```

## 🔒 Security Checklist

- [ ] Enable HTTPS (automatic with most hosts)
- [ ] Configure CORS if using API
- [ ] Set up CSP headers
- [ ] Enable rate limiting on forms
- [ ] Add reCAPTCHA to reservation form (optional)

## 📊 Performance Optimization

### Image Optimization
```bash
# Install imagemagick
brew install imagemagick  # macOS
apt-get install imagemagick  # Linux

# Optimize images
mogrify -resize 1920x1080 -quality 85 *.jpg
```

### Enable Compression
Most hosting platforms enable gzip automatically. Verify:
```bash
curl -H "Accept-Encoding: gzip" -I https://yoursite.com
```

### CDN Setup
- Firebase Hosting: Built-in CDN
- Netlify: Built-in CDN
- Vercel: Built-in CDN
- Others: Use Cloudflare (free)

## 🧪 Testing Production

### Checklist
- [ ] Homepage loads correctly
- [ ] All sections visible
- [ ] Images load properly
- [ ] Forms work
- [ ] Navigation functions
- [ ] Mobile responsive
- [ ] Fast loading (<3 seconds)
- [ ] No console errors

### Tools
- **PageSpeed Insights**: https://pagespeed.web.dev/
- **GTmetrix**: https://gtmetrix.com/
- **WebPageTest**: https://www.webpagetest.org/

## 📱 Mobile App (Future)

This Flutter web app can be converted to mobile apps:

```bash
# Build Android APK
flutter build apk --release

# Build iOS (requires Mac)
flutter build ios --release
```

## 🔄 Continuous Deployment

### GitHub Actions Example
Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Firebase

on:
  push:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter build web --release
      - uses: FirebaseExtended/action-hosting-deploy@v0
        with:
          repoToken: '${{ secrets.GITHUB_TOKEN }}'
          firebaseServiceAccount: '${{ secrets.FIREBASE_SERVICE_ACCOUNT }}'
          channelId: live
```

## 💰 Cost Comparison

| Platform | Free Tier | Paid Plans | Best For |
|----------|-----------|------------|----------|
| Firebase | 10GB storage | $0.026/GB | Easy setup |
| Netlify | 100GB bandwidth | $19/month | Git integration |
| Vercel | 100GB bandwidth | $20/month | Performance |
| GitHub Pages | Unlimited | Free | Simple sites |
| AWS S3 | 5GB storage | Pay as you go | Scalability |

## 🆘 Troubleshooting

### Build Fails
```bash
flutter clean
flutter pub get
flutter build web --release
```

### Images Not Loading
- Check image URLs
- Verify CORS settings
- Ensure images are in assets folder

### Slow Loading
- Optimize images
- Enable CDN
- Check hosting location

### Form Not Working
- Verify form validation
- Check console for errors
- Test on different browsers

## 📞 Support Resources

- **Flutter Web**: https://docs.flutter.dev/platform-integration/web
- **Firebase Hosting**: https://firebase.google.com/docs/hosting
- **Netlify Docs**: https://docs.netlify.com/
- **Vercel Docs**: https://vercel.com/docs

## ✅ Launch Checklist

Final steps before going live:

- [ ] All content updated
- [ ] Images optimized
- [ ] Forms tested
- [ ] Mobile tested
- [ ] Analytics configured
- [ ] SEO metadata added
- [ ] Social media links updated
- [ ] Custom domain configured
- [ ] SSL enabled
- [ ] Performance tested
- [ ] Backup created
- [ ] Team notified

## 🎉 You're Ready!

Your Truck Adda website is ready to launch. Choose your hosting platform and deploy!

**Recommended for beginners**: Firebase Hosting or Netlify
**Recommended for advanced**: AWS S3 + CloudFront or Vercel

---

**Need help?** Check the documentation or Flutter community forums.
