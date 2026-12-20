# Maintaining the portfolio

The dashboard lives at `/portfolio/`. Each card opens its own page at
`/portfolio/<project-folder>/index.html`. GitHub Pages publishes the committed static files
without running Python or Quarto.

## Update an existing project

- For Quarto pages, edit the source `index.qmd` and run `quarto render path/to/index.qmd`
  from the repository root. Commit the resulting HTML, figures, and any new
  dependencies in `portfolio/quarto-assets/`. Analytical projects may need local
  datasets and packages to render.
- Each page controls its own theme through `format.html.theme` in its YAML.
  Omit it to use Quarto's default. Keep the portfolio link in the Markdown body so no
  website template or stylesheet is needed.
- For pages without a Quarto source, edit the HTML directly.
- Edit `portfolio/projects.json` to change its dashboard card details or tools.
- Keep images, figures, and other files the page needs in its project folder,
  and use relative paths to reference them.

## Add a project

1. Create a folder under `portfolio/` using lowercase letters, numbers, and hyphens.
2. Put your project's HTML in that folder as `index.html`.
3. Add a record to `projects.json`. Set `slug` to the exact folder name.
   The order of records sets the order of the cards.

```json
{
  "slug": "my-new-project",
  "title": "My New Project",
  "summary": "A one-sentence description for the dashboard.",
  "tools": ["R", "SQL"],
  "tags": ["Data Visualization"],
  "categories": ["Research"]
}
```

`tools`, `packages`, `tags`, and `categories` are optional arrays. Filters appear
for supported names in tools, tags, or categories.

## Preview and publish

Start a static server from the repository root using your editor’s live preview
or another local web server, then open `/portfolio/` on that server. The dashboard
loads `projects.json` over HTTP.

Commit the HTML, JSON, and any page assets, then push to `main`. In GitHub’s
**Settings → Pages**, keep the deployment source set to **GitHub Actions**.
