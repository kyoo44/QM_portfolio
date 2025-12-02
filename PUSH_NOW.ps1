#!/usr/bin/env powershell
# QM Portfolio - Automated GitHub Push
# This script pushes your portfolio to GitHub

$ErrorActionPreference = "Stop"

Write-Host "🚀 QM Portfolio - GitHub Push Script" -ForegroundColor Cyan
Write-Host "════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

cd C:\QM_portfolio

# Check if we have commits to push
$unpushedCommits = git log origin/main..main 2>/dev/null | wc -l
Write-Host "📦 Commits ready to push: $(git log origin/main..main --oneline 2>/dev/null | Measure-Object | ForEach-Object {$_.Count})" -ForegroundColor Yellow

Write-Host ""
Write-Host "📋 INSTRUCTIONS:" -ForegroundColor Cyan
Write-Host ""
Write-Host "Method 1: Using GitHub CLI (Recommended)" -ForegroundColor Green
Write-Host "─────────────────────────────────────────"
Write-Host "1. Install GitHub CLI: https://github.com/cli/cli"
Write-Host "2. Run: gh auth login"
Write-Host "3. Run: git push origin main"
Write-Host ""

Write-Host "Method 2: Using Personal Access Token" -ForegroundColor Green
Write-Host "────────────────────────────────────────"
Write-Host "1. Generate token: https://github.com/settings/tokens"
Write-Host "   - Select 'Tokens (classic)'"
Write-Host "   - Name: portfolio-deployment"
Write-Host "   - Scope: repo"
Write-Host ""
Write-Host "2. Set the token:"
$token = Read-Host "Paste your GitHub Personal Access Token (leave blank to skip)"

if ($token) {
    Write-Host ""
    Write-Host "🔐 Setting up Git credentials..." -ForegroundColor Cyan
    
    # Set up the remote URL with token
    git remote set-url origin "https://kyoo44:$token@github.com/kyoo44/QM_portfolio.git"
    
    Write-Host "📤 Pushing to GitHub..." -ForegroundColor Cyan
    git push origin main
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ SUCCESS! Code pushed to GitHub!" -ForegroundColor Green
        Write-Host ""
        Write-Host "📋 Next Steps:" -ForegroundColor Cyan
        Write-Host "1. Go to: https://github.com/kyoo44/QM_portfolio/settings/pages" -ForegroundColor Yellow
        Write-Host "2. Source: 'Deploy from a branch'" -ForegroundColor Yellow
        Write-Host "3. Branch: main" -ForegroundColor Yellow
        Write-Host "4. Folder: docs (IMPORTANT!)" -ForegroundColor Yellow
        Write-Host "5. Click: Save" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "🌐 Your portfolio will be live at:" -ForegroundColor Green
        Write-Host "   https://kyoo44.github.io/QM_portfolio/" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "⏱️  GitHub Pages usually takes 1-2 minutes to build" -ForegroundColor Yellow
    } else {
        Write-Host "❌ Push failed. Check your token and try again." -ForegroundColor Red
    }
} else {
    Write-Host "⏭️  Skipped. Use GitHub CLI or provide a Personal Access Token to continue." -ForegroundColor Yellow
}

Write-Host ""
