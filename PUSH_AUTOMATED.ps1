#!/usr/bin/env powershell
# QM Portfolio - Non-Interactive Push Script
# Usage: $env:GITHUB_TOKEN="your_token_here"; .\PUSH_AUTOMATED.ps1

param(
    [string]$Token = $env:GITHUB_TOKEN
)

Write-Host "🚀 QM Portfolio - Automated Push" -ForegroundColor Cyan
Write-Host "════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

cd C:\QM_portfolio

if (-not $Token) {
    Write-Host "❌ ERROR: GitHub token required!" -ForegroundColor Red
    Write-Host ""
    Write-Host "Usage options:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1 - Set token and run:"
    Write-Host '  $env:GITHUB_TOKEN="your_token_here"' -ForegroundColor Green
    Write-Host "  .\PUSH_AUTOMATED.ps1" -ForegroundColor Green
    Write-Host ""
    Write-Host "Option 2 - Pass token as parameter:"
    Write-Host "  .\PUSH_AUTOMATED.ps1 -Token ""your_token_here""" -ForegroundColor Green
    Write-Host ""
    Write-Host "Option 3 - Get token from:"
    Write-Host "  https://github.com/settings/tokens" -ForegroundColor Cyan
    Write-Host ""
    exit 1
}

Write-Host "🔐 Setting up authentication..." -ForegroundColor Cyan
git remote set-url origin "https://kyoo44:$Token@github.com/kyoo44/QM_portfolio.git"

Write-Host "📤 Pushing to GitHub..." -ForegroundColor Cyan
git push origin main 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ SUCCESS! Your code is now on GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Next Steps:" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Go to: https://github.com/kyoo44/QM_portfolio/settings/pages" -ForegroundColor Yellow
    Write-Host "2. Select: Deploy from a branch" -ForegroundColor Yellow
    Write-Host "3. Branch: main" -ForegroundColor Yellow
    Write-Host "4. Folder: docs" -ForegroundColor Yellow
    Write-Host "5. Click: Save" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "⏳ GitHub will build your site (takes 1-2 minutes)" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "🌐 Your portfolio will be live at:" -ForegroundColor Green
    Write-Host "   https://kyoo44.github.io/QM_portfolio/" -ForegroundColor Cyan
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "❌ Push failed!" -ForegroundColor Red
    Write-Host "Check your token and try again" -ForegroundColor Yellow
    Write-Host ""
    exit 1
}
