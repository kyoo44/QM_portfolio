#!/usr/bin/env powershell
<#
QM Portfolio - GitHub Push Setup
This script helps authenticate with GitHub and push your code
#>

Write-Host "╔════════════════════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║     QM PORTFOLIO - GitHub Authentication & Push Setup     ║" -ForegroundColor Cyan
Write-Host "╚════════════════════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# Check current status
Write-Host "📋 Current Status:" -ForegroundColor Yellow
cd c:\QM_portfolio
$commits = git log --oneline -1
Write-Host "   Branch: main" -ForegroundColor Green
Write-Host "   Latest commit: $commits" -ForegroundColor Green
Write-Host ""

# Option 1: Using GitHub CLI (Recommended)
Write-Host "🔑 Option 1: Using GitHub CLI (RECOMMENDED - Most Secure)" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "GitHub CLI allows you to authenticate securely with your GitHub account."
Write-Host ""
Write-Host "Steps:"
Write-Host "1. Download GitHub CLI from: https://github.com/cli/cli/releases"
Write-Host "2. Install it"
Write-Host "3. Run: gh auth login"
Write-Host "4. Choose: GitHub.com"
Write-Host "5. Choose: HTTPS"
Write-Host "6. Authenticate in browser"
Write-Host "7. Come back here and run: git push origin main"
Write-Host ""

# Option 2: Personal Access Token
Write-Host "🔐 Option 2: Using Personal Access Token" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "Steps:"
Write-Host "1. Go to: https://github.com/settings/tokens"
Write-Host "2. Click: Generate new token → Tokens (classic)"
Write-Host "3. Name: portfolio-deployment"
Write-Host "4. Select scope: repo"
Write-Host "5. Click: Generate token"
Write-Host "6. COPY the token (you'll only see it once)"
Write-Host "7. Run the command below (replace YOUR_TOKEN):"
Write-Host ""
Write-Host "git remote set-url origin ""https://kyoo44:YOUR_TOKEN@github.com/kyoo44/QM_portfolio.git"""
Write-Host "git push origin main"
Write-Host ""

# Option 3: SSH
Write-Host "🔒 Option 3: Using SSH (Most Secure Long-term)" -ForegroundColor Cyan
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
Write-Host "Steps:"
Write-Host "1. Generate SSH key:"
Write-Host "   ssh-keygen -t ed25519 -C ""quielbernardo45@gmail.com"""
Write-Host "2. When asked for file, press Enter"
Write-Host "3. When asked for passphrase, press Enter (or set one)"
Write-Host "4. Go to: https://github.com/settings/ssh/new"
Write-Host "5. Add your public key:"
Write-Host "   Type the content from:"
Write-Host "   $HOME\.ssh\id_ed25519.pub"
Write-Host "6. Run:"
Write-Host "   git remote set-url origin git@github.com:kyoo44/QM_portfolio.git"
Write-Host "   git push origin main"
Write-Host ""

Write-Host "⚠️  IMPORTANT: After pushing, enable GitHub Pages:" -ForegroundColor Yellow
Write-Host "   1. Go to: https://github.com/kyoo44/QM_portfolio/settings/pages"
Write-Host "   2. Select: Deploy from a branch"
Write-Host "   3. Branch: main"
Write-Host "   4. Folder: docs (NOT root!)"
Write-Host "   5. Click: Save"
Write-Host ""
Write-Host "Your portfolio will be live at:" -ForegroundColor Green
Write-Host "   https://kyoo44.github.io/QM_portfolio/" -ForegroundColor Cyan
