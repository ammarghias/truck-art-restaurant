#!/bin/bash

# Deploy build/web to GitHub Pages
# Run this AFTER you've pushed your main code to GitHub

echo "🚀 Deploying to GitHub Pages..."

# Check if build/web exists
if [ ! -d "build/web" ]; then
    echo "❌ build/web directory not found. Run ./deploy.sh first!"
    exit 1
fi

# Create a temporary directory
echo "📁 Creating temporary directory..."
TEMP_DIR=$(mktemp -d)

# Copy build files to temp
echo "📋 Copying build files..."
cp -r build/web/* "$TEMP_DIR/"

# Switch to gh-pages branch (create if doesn't exist)
echo "🔀 Switching to gh-pages branch..."
git checkout gh-pages 2>/dev/null || git checkout --orphan gh-pages

# Remove all files except .git
echo "🧹 Cleaning gh-pages branch..."
git rm -rf . 2>/dev/null || true
rm -rf * 2>/dev/null || true

# Copy build files from temp
echo "📦 Adding new build files..."
cp -r "$TEMP_DIR"/* .

# Add and commit
echo "💾 Committing changes..."
git add .
git commit -m "Deploy to GitHub Pages - $(date)"

# Push to gh-pages
echo "⬆️  Pushing to GitHub..."
git push origin gh-pages --force

# Switch back to main branch
echo "🔙 Switching back to main branch..."
git checkout main

# Clean up
rm -rf "$TEMP_DIR"

echo "✅ Deployment complete!"
echo "🌐 Your site will be available at: https://YOUR-USERNAME.github.io/your-repo-name/"
echo "⏱️  It may take a few minutes for GitHub Pages to update."
