= About Me

This is the about page for the Typst GitHub Pages proof of concept.

== What is This?

This project demonstrates using Typst as a static site generator. Typst is
a modern markup-based typesetting system that can export to multiple formats,
including HTML (experimental as of v0.13+).

== How It Works

+ Write content in `.typ` files under `typst/pages/`
+ GitHub Actions runs on push to main branch
+ Docker container with Typst 0.14.0 compiles each file to HTML
+ Generated HTML files are deployed to GitHub Pages

== Technical Details

- *Typst Version:* 0.14.0 (via Docker image `ghcr.io/typst/typst:0.14.0`)
- *HTML Export:* Experimental feature (requires `--features html` flag)
- *Deployment:* GitHub Actions with `actions/deploy-pages`

#link("../index.html")[← Back to Home]

---

#align(center)[
  #emph[This page was generated from Typst markup]
]
