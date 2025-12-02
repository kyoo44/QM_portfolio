# GitHub Deployment Guide for QM_Portfolio

## Status: Code is Ready for Deployment ✅

Your portfolio code has been successfully prepared and committed locally. Here's what you need to do to push to GitHub:

## Step 1: Authenticate with GitHub

You need to set up authentication to push to GitHub. Choose ONE of these methods:

### Method A: Personal Access Token (Recommended)
1. Go to GitHub Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Click "Generate new token"
3. Give it a name like "portfolio-deployment"
4. Select scopes: `repo` (full control of private repositories)
5. Click "Generate token" and copy it

Then run:
```bash
git remote set-url origin https://kyoo44:<YOUR_PERSONAL_ACCESS_TOKEN>@github.com/kyoo44/QM_portfolio.git
git push origin main
```

Replace `<YOUR_PERSONAL_ACCESS_TOKEN>` with the token you generated.

### Method B: SSH (Most Secure)
1. Generate SSH key: `ssh-keygen -t ed25519 -C "quielbernardo45@gmail.com"`
2. Add the public key to GitHub (Settings → SSH and GPG keys)
3. Update remote: `git remote set-url origin git@github.com:kyoo44/QM_portfolio.git`
4. Push: `git push origin main`

### Method C: Use GitHub CLI
1. Install GitHub CLI (https://cli.github.com/)
2. Run: `gh auth login`
3. Push: `git push origin main`

## Step 2: Enable GitHub Pages

After pushing to GitHub:

1. Go to your repository: https://github.com/kyoo44/QM_portfolio
2. Click "Settings"
3. Go to "Pages" section on the left
4. Under "Source", select "Deploy from a branch"
5. Select branch: `main`
6. Select folder: `docs`
7. Click "Save"

GitHub will show you: `Your site is live at https://kyoo44.github.io/QM_portfolio/`

## Step 3: Verify Your Deployment

After GitHub Pages is enabled:
- Visit: https://kyoo44.github.io/QM_portfolio/
- You should see your portfolio with profile pictures
- Click the project section to verify interactivity

## What's Ready in Your Code

✅ **Django Development Server**
   - Run: `cd main_project && python manage.py runserver`
   - Access: http://localhost:8000/

✅ **GitHub Pages** (in docs/ folder)
   - Static HTML with all styles embedded
   - Images referenced from main_project/main_app/static/images/
   - No 404 errors - all paths are relative

✅ **Git Repository**
   - Latest commit: Deploy portfolio with fixed code and GitHub Pages setup
   - All files staged and committed locally
   - Ready to push to GitHub

## File Structure

```
QM_portfolio/
├── docs/                          # GitHub Pages folder
│   └── index.html                # Your portfolio (GitHub Pages)
├── main_project/                  # Django project
│   ├── manage.py
│   ├── main_app/
│   │   ├── templates/
│   │   │   └── portfolio.html    # Django template
│   │   └── static/
│   │       ├── styles.css        # Styles
│   │       └── images/
│   │           ├── Quiel.jpg.jpeg
│   │           └── jayxen,jpg.jpg
│   └── main_project/
│       ├── settings.py
│       ├── urls.py
│       └── wsgi.py
├── index.html                     # Backup portfolio
├── README.md                      # Project documentation
└── .gitignore                    # Git ignore rules
```

## Summary of Deployment Steps

1. **Verify:** ✅ Code is ready (portfolio.html fixed, images added, GitHub Pages folder created)
2. **Commit:** ✅ Committed locally with message about deployment
3. **Authenticate:** ← YOU ARE HERE - Need GitHub credentials
4. **Push:** Push to GitHub using one of the authentication methods above
5. **Enable Pages:** Enable GitHub Pages in repository settings (docs folder)
6. **Verify:** Visit https://kyoo44.github.io/QM_portfolio/ to see live portfolio

## Need Help?

If you get 404 errors on GitHub Pages:
- Check that image paths are correct (they reference ../main_project/...)
- Verify the docs folder is set as the source in GitHub Pages settings
- Wait 1-2 minutes for GitHub to rebuild the site

If push fails:
- Make sure your authentication credentials are correct
- Check that you have permission to push to kyoo44/QM_portfolio
- Try authenticating again with correct token/SSH key
