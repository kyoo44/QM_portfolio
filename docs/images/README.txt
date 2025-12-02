COPY IMAGES HERE

To make GitHub Pages serve your profile images, copy the actual image files into this folder before pushing.

From PowerShell (run in C:\QM_portfolio):

mkdir docs\images
copy main_project\main_app\static\images\Quiel.jpg.jpeg docs\images\
copy main_project\main_app\static\images\"jayxen,jpg.jpg" docs\images\

(Optional: rename the jayxen file to remove the comma)
ren docs\images\"jayxen,jpg.jpg" jayxen.jpg

After copying, commit and push the branch that contains the `docs/` folder so GitHub Pages can publish the images.
