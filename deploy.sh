#!/bin/sh
set -eu

# Run from the project directory, even when invoked from elsewhere.
cd "$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

mdbook build
cd gh-pages
git add .
git commit -m "deploy"
git push origin gh-pages
