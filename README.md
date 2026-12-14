# Paul Robin — personal website

A [Jekyll](https://jekyllrb.com/) site for GitHub Pages (theme: minima), adapted
from [irene-li.github.io](https://github.com/Irene-Li/irene-li.github.io).

Everything you'll want to change lives in **Markdown** (`.md`) or **data**
(`.yml`) files. You never need to touch HTML. After editing, commit and push —
GitHub Pages rebuilds the site automatically within a minute or two.

## Putting it online (once)

1. On GitHub, create a **public** repository named exactly
   `YOUR-USERNAME.github.io` (replace with your GitHub username).
2. Upload the contents of this folder (not the folder itself) to it — either
   drag-and-drop on the GitHub website ("Add file → Upload files"), or:
   ```bash
   cd paul-robin-website
   git init && git add . && git commit -m "First version"
   git branch -M main
   git remote add origin https://github.com/YOUR-USERNAME/YOUR-USERNAME.github.io.git
   git push -u origin main
   ```
3. In the repository: **Settings → Pages → Build and deployment**, set
   *Source* to "Deploy from a branch", branch `main`, folder `/ (root)`.
4. Your site appears at `https://YOUR-USERNAME.github.io`.

## Before you go live — to-do

- [ ] Replace `assets/images/me.jpg` with your photo (same file name).
- [ ] Add your CV as `assets/CV.pdf` (the "CV" menu tab points there).
- [ ] Replace the placeholder figures in `assets/images/` (`interest-*.svg`,
      `post-*.svg`). You can use `.png`/`.jpg` instead — just update the
      `image:` path in the matching file.
- [ ] Check `email:` in `_config.yml`, and fill in `scholar_url`, `orcid_url`,
      `github_username`, `bluesky_url` if you want them shown (empty = hidden).
- [ ] Edit the research write-ups in `_posts/`. The four newest ones are marked
      `# DRAFT` at the top: their summaries were written from the paper titles.
- [ ] Teaching PDFs still link to the old WordPress site. If you plan to close
      it, download them into `assets/teaching/` and update the links in
      `teaching.md`.

## Where things live

| I want to change…                    | Edit this file |
|--------------------------------------|----------------|
| Homepage intro / bio                 | `index.md` |
| Homepage "research interests" blocks | `_data/interests.yml` (text + which image) |
| A research project                   | the matching file in `_posts/` |
| Publications and press               | `publications.md` |
| Teaching                             | `teaching.md` |
| Menu tabs (add/remove/rename)        | `_data/navigation.yml` |
| Name, email, social links            | `_config.yml` |
| Banner image                         | replace `assets/images/banner.svg` (or point `_includes/header.html` to a new file) |
| Colours                              | top of `assets/main.scss` |

## Adding a research project

Create a file in `_posts/` named `YYYY-MM-DD-short-name.md`. Projects are
listed newest first, by that date.

```markdown
---
layout: post
title: My project title
image: /assets/images/my-figure.png
summary: >-
  One or two sentences. Shown highlighted at the top of the project page,
  and as the text on the Research page.
paper_url: "https://..."              # optional — adds a "Read the paper" link
paper_title: "Read the paper — ..."   # optional label for that link
---

The full write-up goes here (as many paragraphs as you like).
Maths works too: $E = mc^2$ inline, or $$ ... $$ for display.
```

## Previewing locally (optional)

```bash
bundle install
bundle exec jekyll serve
```

then open <http://localhost:4000>.
