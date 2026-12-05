#!/usr/bin/env bash
set -e

TAG="v$(date +%Y.%m.%d-%H%M%S)"

git add -A
git commit -m "${1:-update}"
git tag -a "$TAG" -m "$TAG"
git push -u origin HEAD
git push origin "$TAG"

echo "搞定：$TAG"
