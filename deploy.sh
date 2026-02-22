#!/bin/bash

# Flutter Web Deployment Script for GitHub Pages
# This script builds and deploys your Flutter web app to GitHub Pages

echo "🚀 Starting deployment process..."

# Step 1: Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean

# Step 2: Get dependencies
echo "📦 Getting dependencies..."
flutter pub get

# Step 3: Build for web with base href for GitHub Pages
echo "🔨 Building Flutter web app..."
# Replace 'truck-art-restaurant' with your actual GitHub repository name if different
flutter build web --release --base-href "/truck-art-restaurant/"

# Step 4: Create .nojekyll file (important for GitHub Pages)
echo "📝 Creating .nojekyll file..."
touch build/web/.nojekyll

echo "✅ Build complete! Files are in build/web/"
echo ""
echo "📋 Next steps:"
echo "1. Create a new repository on GitHub"
echo "2. Run: git init (if not already a git repo)"
echo "3. Run: git add ."
echo "4. Run: git commit -m 'Initial commit'"
echo "5. Run: git branch -M main"
echo "6. Run: git remote add origin https://github.com/YOUR-USERNAME/your-repo-name.git"
echo "7. Run: git push -u origin main"
echo "8. Run: ./deploy_to_gh_pages.sh"
