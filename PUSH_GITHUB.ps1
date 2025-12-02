#!/usr/bin/env powershell
# QM Portfolio - GitHub Push Script

Write-Host "Push QM Portfolio to GitHub" -ForegroundColor Cyan
Write-Host ""

cd C:\QM_portfolio

Write-Host "Get your GitHub Personal Access Token:" -ForegroundColor Yellow
Write-Host "1. Visit: https://github.com/settings/tokens" -ForegroundColor White
Write-Host "2. Click 'Generate new token (classic)'" -ForegroundColor White
Write-Host "3. Name: portfolio-deployment" -ForegroundColor White
Write-Host "4. Check scope: repo" -ForegroundColor White
Write-Host "5. Generate and copy the token" -ForegroundColor White
Write-Host ""

$token = Read-Host "Paste your GitHub Personal Access Token"

if ($token) {
    Write-Host ""
    Write-Host "Setting up Git credentials..." -ForegroundColor Cyan
    git remote set-url origin "https://kyoo44:$token@github.com/kyoo44/QM_portfolio.git"
    
    Write-Host "Pushing code to GitHub..." -ForegroundColor Cyan
    $branch = git rev-parse --abbrev-ref HEAD
    git push origin $branch -u
    
    if ($LASTEXITCODE -eq 0) {
        Write-Host ""
        Write-Host "SUCCESS! Code pushed to GitHub!" -ForegroundColor Green
        Write-Host ""
        Write-Host "Next: Enable GitHub Pages at:" -ForegroundColor Cyan
        Write-Host "https://github.com/kyoo44/QM_portfolio/settings/pages" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Settings:" -ForegroundColor Yellow
        Write-Host "- Source: Deploy from a branch" -ForegroundColor White
        Write-Host "- Branch: main" -ForegroundColor White
        Write-Host "- Folder: /docs" -ForegroundColor White
        Write-Host ""
        Write-Host "Your portfolio will be at:" -ForegroundColor Green
        Write-Host "https://kyoo44.github.io/QM_portfolio/" -ForegroundColor Cyan
    }
    else {
        Write-Host "Push failed. Check your token." -ForegroundColor Red
    }
}
else {
    Write-Host "No token provided." -ForegroundColor Yellow
}
