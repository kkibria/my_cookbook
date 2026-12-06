#!/bin/sh
set -eu

# Run from the project directory, even when invoked from elsewhere.
cd "$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"

# Publish from an isolated checkout; gh-pages/ may only contain build output.
git fetch origin gh-pages
deploy_dir=$(mktemp -d "${TMPDIR:-/tmp}/my-cookbook-deploy.XXXXXX")
cleanup() {
    git worktree remove --force "$deploy_dir"
}
git worktree add --detach "$deploy_dir" FETCH_HEAD
trap cleanup EXIT
trap 'exit 1' HUP INT TERM

mdbook build --dest-dir "$deploy_dir/docs"
git -C "$deploy_dir" add -- docs
if ! git -C "$deploy_dir" diff --cached --quiet; then
    git -C "$deploy_dir" commit -m "deploy"
fi
git -C "$deploy_dir" push origin HEAD:gh-pages
