# Project dashboard

Edit the `projects` list in [projects.json](projects.json). Cards appear in list order.
Copy the template for a new card. Use the folder name from `proj/<slug>/index.html`
as its slug. The dashboard reads the JSON on every page load.

Run `./build.sh preview` from the repository root and open
http://localhost:8000/portfolio/. Save your changes and refresh.
Push to `main` to publish through GitHub Pages.

Only new project pages need their own HTML and assets. Keep `quarto-assets/`
because existing pages load shared scripts and styles from it.
