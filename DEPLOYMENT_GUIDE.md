# Free Deployment Guide - No Budget Required! 🚀

This guide shows you how to deploy your Truck Art Restaurant website for FREE using GitHub Pages.

## Option 1: GitHub Pages (Recommended) ⭐

### Prerequisites
- Git installed on your computer
- A GitHub account (free at github.com)

### Step-by-Step Instructions

#### 1. Create GitHub Repository
1. Go to https://github.com/new
2. Name your repository (e.g., `truck-art-restaurant`)
3. Keep it Public (required for free GitHub Pages)
4. Click "Create repository"

#### 2. Update Deployment Script
Open `deploy.sh` and replace `your-repo-name` with your actual repository name:
```bash
flutter build web --release --base-href "/truck-art-restaurant/"
```

#### 3. Initialize Git (if not already done)
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
```

#### 4. Connect to GitHub
Replace YOUR-USERNAME and your-repo-name:
```bash
git remote add origin https://github.com/YOUR-USERNAME/your-repo-name.git
git push -u origin main
```

#### 5. Build and Deploy
```bash
# Make scripts executable
chmod +x deploy.sh deploy_to_gh_pages.sh

# Build the web app
./deploy.sh

# Deploy to GitHub Pages
./deploy_to_gh_pages.sh
```

#### 6. Enable GitHub Pages
1. Go to your repository on GitHub
2. Click "Settings" → "Pages"
3. Under "Source", select "gh-pages" branch
4. Click "Save"

#### 7. Access Your Site
Your site will be live at:
```
https://YOUR-USERNAME.github.io/your-repo-name/
```

Wait 2-5 minutes for the first deployment to complete.

---

## Option 2: Firebase Hosting (Alternative)

### Setup
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login to Firebase
firebase login

# Initialize Firebase
firebase init hosting
```

### Configuration
When prompted:
- Select "Create a new project" or use existing
- Set public directory to: `build/web`
- Configure as single-page app: Yes
- Set up automatic builds: No

### Deploy
```bash
# Build
flutter build web --release

# Deploy
firebase deploy --only hosting
```

Your site will be at: `https://your-project.web.app`

---

## Option 3: Netlify (Alternative)

### Via Netlify Drop (Easiest)
1. Build your app: `flutter build web --release`
2. Go to https://app.netlify.com/drop
3. Drag and drop the `build/web` folder
4. Done! You'll get a URL like: `https://random-name.netlify.app`

### Via Git (Automatic Deployments)
1. Push your code to GitHub
2. Go to https://app.netlify.com
3. Click "New site from Git"
4. Connect your repository
5. Build settings:
   - Build command: `flutter build web --release`
   - Publish directory: `build/web`
6. Click "Deploy site"

---

## Option 4: Vercel (Alternative)

### Setup
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
flutter build web --release
cd build/web
vercel
```

Follow the prompts, and you'll get a URL like: `https://your-project.vercel.app`

---

## Comparison

| Platform | Setup Time | Custom Domain | Bandwidth | Best For |
|----------|-----------|---------------|-----------|----------|
| GitHub Pages | 5 min | Yes (free) | Unlimited | Simple demos |
| Firebase | 10 min | Yes (free) | 10GB/day | Production sites |
| Netlify | 2 min | Yes (free) | 100GB/month | Quick demos |
| Vercel | 5 min | Yes (free) | 100GB/month | Modern apps |

---

## Troubleshooting

### GitHub Pages shows 404
- Make sure `--base-href` matches your repo name
- Check that gh-pages branch exists
- Verify GitHub Pages is enabled in Settings

### Blank page on deployment
- Check browser console for errors
- Verify `.nojekyll` file exists in build/web
- Clear browser cache

### Assets not loading
- Check `--base-href` is correct
- Verify assets are in pubspec.yaml
- Check file paths are relative

---

## Updating Your Site

After making changes:
```bash
# Rebuild and redeploy
./deploy.sh
./deploy_to_gh_pages.sh
```

---

## Custom Domain (Optional - Free!)

### With GitHub Pages
1. Buy a domain (or use free subdomain from Freenom)
2. Add CNAME file to build/web with your domain
3. Configure DNS:
   - Type: A
   - Host: @
   - Value: 185.199.108.153 (and 3 other GitHub IPs)
4. Add domain in GitHub Settings → Pages

### With Netlify/Vercel
- Just add your domain in their dashboard
- They provide free SSL automatically

---

## Need Help?

Common issues:
- **Build fails**: Run `flutter doctor` and fix any issues
- **Deployment fails**: Check you're on the right branch
- **Site not updating**: Clear cache or wait 5 minutes

---

## Share with Your Client

Send them the URL:
```
https://YOUR-USERNAME.github.io/your-repo-name/
```

They can view it on any device with a browser - no installation needed!

---

## Next Steps

Once client approves:
1. Consider a custom domain ($10-15/year)
2. Set up analytics (Google Analytics - free)
3. Add contact form backend (Formspree - free tier)
4. Optimize images for faster loading

**Total Cost: $0** 🎉
