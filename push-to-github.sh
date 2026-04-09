#!/bin/bash
# GitHub Push Helper Script

echo "======================================="
echo "  GitHub Push Helper for ProductApi"
echo "======================================="
echo ""

# Check if we're in the right directory
if [ ! -f "ProductApi.sln" ]; then
    echo "❌ Error: ProductApi.sln not found!"
    echo "Please run this script from /app directory"
    exit 1
fi

echo "✅ Repository initialized and committed"
echo ""

# Check current remote
echo "📡 Checking current remote configuration..."
git remote -v
echo ""

# If no remote exists, help user add it
if ! git remote | grep -q origin; then
    echo "⚠️  No remote 'origin' found"
    echo ""
    echo "Please follow these steps:"
    echo ""
    echo "1️⃣  Create a new repository on GitHub:"
    echo "    → Go to: https://github.com/new"
    echo "    → Repository name: ProductApi-DotNet8 (or your choice)"
    echo "    → DO NOT initialize with README"
    echo ""
    echo "2️⃣  After creating, copy YOUR repository URL"
    echo "    Example: https://github.com/YOUR-USERNAME/ProductApi-DotNet8.git"
    echo ""
    echo "3️⃣  Add the remote (replace with YOUR URL):"
    echo "    git remote add origin https://github.com/YOUR-USERNAME/ProductApi-DotNet8.git"
    echo ""
    echo "4️⃣  Push to GitHub:"
    echo "    git push -u origin main"
    echo ""
else
    echo "✅ Remote 'origin' is configured"
    echo ""
    echo "📤 Ready to push! Run:"
    echo "    git push -u origin main"
    echo ""
    echo "If you need to change the remote:"
    echo "    git remote remove origin"
    echo "    git remote add origin YOUR-REPO-URL"
fi

echo ""
echo "======================================="
echo "📖 For detailed instructions, see:"
echo "    cat GITHUB_SETUP.md"
echo "======================================="
