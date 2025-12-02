# Quiel & Jayxen's Portfolio

A portfolio website built with Django that also works on GitHub Pages.

## Project Structure

```
QM_portfolio/
├── index.html                 # GitHub Pages homepage
├── main_project/              # Django project
│   ├── manage.py
│   ├── main_app/
│   │   ├── urls.py
│   │   ├── views.py
│   │   ├── templates/
│   │   │   └── portfolio.html
│   │   └── static/
│   │       ├── styles.css
│   │       └── images/        # Add quiel.jpg and jayxen.jpg here
│   ├── main_project/
│   │   ├── settings.py
│   │   ├── urls.py
│   │   └── wsgi.py
│   └── db.sqlite3
```

## Django Development Setup

### Prerequisites
- Python 3.8+
- pip

### Installation

1. Navigate to the project directory:
   ```bash
   cd main_project
   ```

2. Create a virtual environment (optional but recommended):
   ```bash
   python -m venv venv
   # On Windows
   venv\Scripts\activate
   # On macOS/Linux
   source venv/bin/activate
   ```

3. Install Django:
   ```bash
   pip install django
   ```

4. Run migrations:
   ```bash
   python manage.py migrate
   ```

5. Start the development server:
   ```bash
   python manage.py runserver
   ```

6. Open your browser and navigate to:
   ```
   http://127.0.0.1:8000/
   ```

### Adding Images

1. Place your profile images in `main_app/static/images/`:
   - `quiel.jpg` (Quiel's profile picture)
   - `jayxen.jpg` (Jayxen's profile picture)

2. Images should be at least 180x180 pixels for best appearance.

## GitHub Pages Deployment

### Setup

1. Create a GitHub repository named `<username>.github.io`
2. Push your code to the repository
3. The `index.html` file in the root directory will be served as your portfolio

### Features

- **Responsive Design**: Works on desktop, tablet, and mobile devices
- **Dual Platform**: Same content works on both Django development server and GitHub Pages
- **Professional Styling**: Modern gradient background with smooth animations

## File Descriptions

### Django Files
- **`main_project/urls.py`**: Routes the portfolio view to the root URL
- **`main_app/urls.py`**: App-level URL routing
- **`main_app/views.py`**: Django view that renders the portfolio template
- **`main_app/templates/portfolio.html`**: Django template with static file references
- **`main_project/settings.py`**: Django configuration including static file settings

### Static Files
- **`main_app/static/styles.css`**: Stylesheet for the portfolio
- **`main_app/static/images/`**: Directory for profile images

### GitHub Pages
- **`index.html`**: Standalone HTML file for GitHub Pages (no Django needed)

## Notes

- The Django version uses Django's `{% static %}` template tag for serving static files
- The GitHub Pages version is self-contained with inline CSS
- To use the same images on both platforms, place them in `main_app/static/images/`
- Images are referenced by filename in both versions (e.g., `quiel.jpg`)

## Troubleshooting

### Django doesn't find images
- Ensure images are in `main_project/main_app/static/images/`
- Run `python manage.py collectstatic` if needed (for production)

### CSS not loading on Django
- Check that `DEBUG = True` in settings.py
- Verify static files path is correct

### GitHub Pages showing blank images
- Add your images to a `docs/` folder in your repository or use an online image URL
- Alternatively, base64 encode images in the HTML

## License

Open source portfolio project
