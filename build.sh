#!/bin/bash
set -e

echo "Building Typst site..."

# Create output directory
mkdir -p dist

# Find all .typ files in typst/pages and compile them to HTML
find typst/pages -name "*.typ" | while read -r typfile; do
    # Get relative path from typst/pages/
    relpath="${typfile#typst/pages/}"

    # Convert .typ extension to .html
    htmlfile="${relpath%.typ}.html"

    # Create output directory if needed
    outdir="dist/$(dirname "$htmlfile")"
    mkdir -p "$outdir"

    # Compile Typst to HTML
    echo "Compiling $typfile -> dist/$htmlfile"
    TYPST_FEATURES=html typst compile --format html "$typfile" "dist/$htmlfile"
done

echo "Build complete! Output in dist/"
