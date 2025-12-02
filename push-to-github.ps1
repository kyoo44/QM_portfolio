#!/usr/bin/env powershell
# QM Portfolio - GitHub Push Script
# Run this script to push your portfolio to GitHub

# IMPORTANT: You need a GitHub Personal Access Token first
# 1. Go to: https://github.com/settings/tokens
# 2. Click "Generate new token" -> "Tokens (classic)"
# 3. Name: "portfolio-deployment"
# 4. Select scope: repo (Full control of private repositories)
# 5. Click Generate and COPY the token
# 6. Replace TOKEN_HERE below with your actual token

$token = "TOKEN_HERE"  # ← REPLACE THIS WITH YOUR GITHUB TOKEN

if ($token -eq "TOKEN_HERE") {
    Write-Host "ERROR: Please replace TOKEN_HERE with your actual GitHub Personal Access Token" -ForegroundColor Red
    Write-Host "Get it from: https://github.com/settings/tokens" -ForegroundColor Yellow
    exit 1
}

# Navigate to project
cd C:\QM_portfolio

Write-Host "📍 Current directory: $pwd" -ForegroundColor Cyan
Write-Host ""

# Configure git with token
Write-Host "🔐 Setting up GitHub authentication..." -ForegroundColor Cyan
git remote set-url origin "https://kyoo44:$token@github.com/kyoo44/QM_portfolio.git"

# Push to GitHub
Write-Host "📤 Pushing to GitHub..." -ForegroundColor Cyan
git push origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ SUCCESS! Your code has been pushed to GitHub" -ForegroundColor Green
    Write-Host ""
    Write-Host "📋 Next steps:" -ForegroundColor Cyan
    Write-Host "1. Go to: https://github.com/kyoo44/QM_portfolio/settings/pages" -ForegroundColor Yellow
    Write-Host "2. Under 'Source', select: Deploy from a branch" -ForegroundColor Yellow
    Write-Host "3. Select branch: main" -ForegroundColor Yellow
    Write-Host "4. Select folder: docs ← IMPORTANT!" -ForegroundColor Yellow
    Write-Host "5. Click Save" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "🌐 Your portfolio will be live at:" -ForegroundColor Green
    Write-Host "   https://kyoo44.github.io/QM_portfolio/" -ForegroundColor Cyan
} else {
    Write-Host "❌ FAILED: Could not push to GitHub" -ForegroundColor Red
    Write-Host "   Check your token is correct and try again" -ForegroundColor Yellow
}
