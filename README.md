## https://gyanmishra.github.io

Personal website, built from [`markdown-site/`](markdown-site/): a minimal pandoc site based on
[markdownhomepage](https://github.com/markdownhomepage/markdownhomepage.github.io).
`.github/workflows/deploy.yml` builds it and publishes to GitHub Pages on every push to `main`.

## Markdown site

Edit `index.md`, `p/*.md`, and `site.yaml`. Every `.md` in `p/` is published. To keep a page
unpublished, store it in a folder outside `p/` (for example `drafts/`). New blog posts start from
`p/blog-template.md` and are listed in `p/blogs.md`.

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

[Inspired by ](https://blog.stephenturner.us/p/personal-website?utm_source=post-email-title&publication_id=161890&post_id=219405308&utm_campaign=email-post-title&isFreemail=true&r=2x2wo5&triedRedirect=true)
