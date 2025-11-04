= Welcome to My Typst Site

This is a proof of concept of using Typst as a static site generator for GitHub Pages.

== Features

- Write content in Typst markup
- Automatic HTML generation via GitHub Actions
- Deploy to GitHub Pages automatically

== About This Site

This site demonstrates how Typst's experimental HTML export feature can be used
to create static websites. Each `.typ` file in the `typst/pages/` directory
corresponds to an HTML page.

#link("/about/me.html")[Learn more about me]

== Getting Started

To create a new page, simply add a `.typ` file to the `typst/pages/` directory.
The build process will automatically convert it to HTML and deploy it.

=== Example

```typst
= My New Page

Content goes here!
```

#emph[Built with Typst 0.14.0]
