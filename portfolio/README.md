# Maintaining the portfolio

The dashboard lives at `/portfolio/`. Each card opens its own page at
`/portfolio/<project-folder>/index.html`. Edit the HTML directly and push to
`main`. GitHub Pages publishes the static files without a Python or Quarto build.

## Update an existing project

- Edit `portfolio/<project-folder>/index.html` to change the project page.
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
