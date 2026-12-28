#!/usr/bin/env bash
# Gera a versão web da Oficina do Noel dentro da vitrine. Não publica nada.
# Uso: ./montar.sh [pasta do site no endereço, padrão /vitrine]
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
base="${1:-/vitrine}/oficina"
cd "$here/../santa-game"
out=build/vitrine-web
rm -rf "$out"
WEB_BASE="$base" npx expo export --platform web --max-workers 2 --output-dir "$out"
# Os exemplos do template não fazem parte da vitrine.
rm -f "$out"/{index,orbita,_sitemap}.html
printf '<!doctype html><meta http-equiv="refresh" content="0;url=games/oficina-do-noel">' >"$out/index.html"
rm -rf "$here/oficina"
cp -r "$out" "$here/oficina"
# O GitHub Pages esconde pastas que começam com _ sem este arquivo.
touch "$here/.nojekyll"
