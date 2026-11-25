# kuz-website

Simple "coming soon" placeholder page for GitHub Pages, with a link to a resume PDF. Set as the redirect target for the old site.

## Structure

- `index.html` — the coming soon page (font: Source Code Pro)
- `assets/resume.pdf` — resume, linked from the page
- `resume/` — editable source for the resume (`resume.html` + `resume.css`, US Letter, two pages)

## Editing the resume

Edit `resume/resume.html` for content and `resume/resume.css` for layout (type size, spacing and column widths are variables at the top). Open the HTML in a browser to preview, then render the PDF:

```bash
./resume/build-pdf.sh                    # preview -> resume/resume.pdf (git-ignored)
./resume/build-pdf.sh assets/resume.pdf  # publish: overwrite the PDF the site links to
```

Needs Chrome/Chromium (or set `CHROME=/path/to/chrome`) and network access so Source Code Pro can load from Google Fonts.

## Deploying to GitHub Pages

1. Push this repo to GitHub.
2. In the repo settings, go to **Pages** and set the source to the `main` branch, root folder.
3. GitHub will publish at `https://<username>.github.io/<repo>/` (or a custom domain if configured below).

## Custom domain

This repo is configured for `kuzn.me` via the `CNAME` file. Point the domain's DNS at GitHub Pages per [GitHub's docs](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site) — typically an `A`/`ALIAS` record at the apex (or a `CNAME` record if using a `www` subdomain) pointing to GitHub Pages' servers.
