#!/usr/bin/env powershell
# QM Portfolio - GitHub Push Script

Write-Host "🚀 QM Portfolio - GitHub Push Script" -ForegroundColor Cyan
Write-Host "════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

cd C:\QM_portfolio

Write-Host "📋 GitHub Authentication Required" -ForegroundColor Cyan
Write-Host ""
Write-Host "To get your Personal Access Token:" -ForegroundColor Yellow
Write-Host "1. Go to: https://github.com/settings/tokens" -ForegroundColor White
Write-Host "2. Click 'Generate new token (classic)'" -ForegroundColor White
Write-Host "3. Name: portfolio-deployment" -ForegroundColor White
Write-Host "4. Scope: ✓ repo" -ForegroundColor White
Write-Host "5. Generate and copy the token" -ForegroundColor White
Write-Host ""

$token = Read-Host "Paste your GitHub Personal Access Token"

if ($token) {
    Write-Host ""
    Write-Host "🔐 Setting up Git credentials..." -ForegroundColor Cyan
    git remote set-url origin "https://kyoo44:$token@github.com/kyoo44/QM_portfolio.git"
    
    Write-Host "📤 Pushing code to GitHub..." -ForegroundColor Cyan
    $currentBranch = git rev-parse --abbrev-ref HEAD
    git push origin $currentBranch -u
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "✅ SUCCESS! Code pushed to GitHub!" -ForegroundColor Green
        Write-Host ""
        Write-Host "📋 Next Steps - Enable GitHub Pages:" -ForegroundColor Cyan
        Write-Host "1. Go to: https://github.com/kyoo44/QM_portfolio/settings/pages" -ForegroundColor Yellow
        Write-Host "2. Under 'Build and deployment':" -ForegroundColor Yellow
        Write-Host "   - Source: 'Deploy from a branch'" -ForegroundColor Yellow
        Write-Host "   - Branch: main" -ForegroundColor Yellow
        Write-Host "   - Folder: /docs (IMPORTANT!)" -ForegroundColor Yellow
        Write-Host "3. Click: Save" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "🌐 Your portfolio will be live at:" -ForegroundColor Green
        Write-Host "   https://kyoo44.github.io/QM_portfolio/" -ForegroundColor Cyan
        Write-Host ""
        Write-Host "⏱️  GitHub Pages usually takes 1-2 minutes to build" -ForegroundColor Yellow
    }
    else {
        Write-Host "❌ Push failed. Check your token and internet connection." -ForegroundColor Red
    }
}
else {
    Write-Host "⏭️  No token provided. Exiting." -ForegroundColor Yellow
}

Write-Host ""
