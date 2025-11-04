# Typst GitHub Pages - Proof of Concept

This repository demonstrates using [Typst](https://typst.app/) as a static site generator for GitHub Pages. Each Typst file in the `typst/pages/` directory is automatically compiled to HTML and deployed.

## Features

- Write content using Typst's powerful markup language
- Automatic HTML generation using Typst 0.14.0
- Seamless deployment to GitHub Pages via GitHub Actions
- Simple directory-based routing (`typst/pages/index.typ` → `index.html`)

## Directory Structure

```
typst-gh-pages/
├── typst/
│   └── pages/          # Typst source files
│       ├── index.typ   # → index.html
│       └── about/
│           └── me.typ  # → about/me.html
├── .github/
│   └── workflows/
│       └── deploy.yml  # GitHub Actions workflow
├── build.sh            # Build script
└── README.md
```

## How It Works

1. **Write Content**: Create `.typ` files in `typst/pages/`
2. **Push to GitHub**: Commit and push to the `main` branch
3. **Automatic Build**: GitHub Actions runs the build script using `ghcr.io/typst/typst:0.14.0`
4. **Deploy**: Generated HTML files are deployed to GitHub Pages

## Setup Instructions

### 1. Enable GitHub Pages

1. Go to your repository **Settings** → **Pages**
2. Under "Build and deployment", select **GitHub Actions** as the source

### 2. Add Your Content

Create new pages by adding `.typ` files to `typst/pages/`:

```typst
#set page(width: auto, height: auto, margin: 0pt)
#set text(font: "Liberation Sans", size: 11pt)

= My New Page

This is my content!

#link("/index.html")[Back to Home]
```

### 3. Commit and Push

```bash
git add .
git commit -m "Add new page"
git push origin main
```

The GitHub Actions workflow will automatically build and deploy your site.

## Typst Configuration

The example pages use these settings for web output:

```typst
#set page(width: auto, height: auto, margin: 0pt)
#set text(font: "Liberation Sans", size: 11pt)
```

This creates flexible HTML output without fixed page dimensions.

## Build Process

The `build.sh` script:

1. Finds all `.typ` files in `typst/pages/`
2. Compiles each to HTML using `TYPST_FEATURES=html typst compile --format html`
3. Preserves directory structure in the `dist/` output folder
4. Deploys to GitHub Pages

## Important Notes

- **Experimental Feature**: Typst's HTML export is experimental (as of v0.14.0)
- **Feature Flag Required**: Must use `TYPST_FEATURES=html` environment variable
- **No CSS Styling**: Generated HTML is semantic without built-in styling
- **Production Warning**: Consider stability requirements before using in production

## Local Development

To test locally (requires Docker):

```bash
docker run --rm -v $(pwd):/workspace -w /workspace \
  ghcr.io/typst/typst:0.14.0 /bin/sh -c "./build.sh"
```

Then serve the `dist/` directory with any static file server:

```bash
cd dist
python3 -m http.server 8000
```

## Resources

- [Typst Documentation](https://typst.app/docs/)
- [Typst HTML Export](https://typst.app/docs/reference/html/)
- [GitHub Pages Documentation](https://docs.github.com/en/pages)
- [Typst Forum: HTML Export Discussion](https://forum.typst.app/t/my-website-is-now-built-with-typsts-new-experimental-html-exporter/1988)

## License

This proof of concept is provided as-is for demonstration purposes.
