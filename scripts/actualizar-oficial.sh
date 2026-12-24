#!/usr/bin/env bash
# Trae la última versión del repo oficial a vendor/agentic-web (sin tests ni .github).
# Uso: bash scripts/actualizar-oficial.sh
set -euo pipefail
raiz="$(cd "$(dirname "$0")/.." && pwd)"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
url=https://github.com/cognizant-ai-labs/agentic-web
git clone --quiet --depth 1 "$url" "$tmp/repo"
commit="$(git -C "$tmp/repo" log -1 --format='%H %cs')"
rm -rf "$tmp/repo/.git" "$tmp/repo/.github" "$tmp/repo/tests"
rm -rf "$raiz/vendor/agentic-web"
mkdir -p "$raiz/vendor"
mv "$tmp/repo" "$raiz/vendor/agentic-web"
printf '%s\n%s\n' "$url" "$commit" > "$raiz/vendor/agentic-web.version"
echo "Actualizado a $commit"
echo "Revisa los cambios con: git diff --stat -- vendor"
