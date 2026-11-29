## https://gyanmishra.github.io

Personal website, built from [`markdown-site/`](markdown-site/): a minimal pandoc site based on
[markdownhomepage](https://github.com/markdownhomepage/markdownhomepage.github.io).
`.github/workflows/deploy.yml` builds it and publishes to GitHub Pages on every push to `main`.

## Markdown site

Edit `index.md`, `p/*.md`, and `site.yaml`. Every `.md` in `p/` is published; `drafts/` is not
(the blog pages live there until they are ready: move them back to `p/` and re-add the Blogs button in `index.md`).

Preview locally:

```sh
cd markdown-site
make            # needs pandoc: brew install pandoc
open index.html
```

## Publishing changes

```sh
./publish.sh "Describe what you changed"
```

Builds the site to check for errors, commits everything, pushes to GitHub, and waits for the deploy to finish.
