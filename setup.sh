#!/usr/bin/env bash
# setup.sh <slug> [host/pfad] — ersetzt die Platzhalter in diesem frisch angelegten Repo.
#   ./setup.sh wetterstation                               # wetterstation.elmarhepp.de
#   ./setup.sh elmos-sky games.elmarhepp.de/games/elmos-sky
# Danach: committen, pushen, `neue-app <slug> [--pfad …]` aufrufen. Das Skript löscht sich selbst.
set -euo pipefail
slug=${1:?Aufruf: ./setup.sh <slug> [host/pfad]}
[[ "$slug" =~ ^[a-z0-9][a-z0-9-]{1,30}$ ]] || { echo "ungültiger Slug" >&2; exit 1; }
if [ -n "${2:-}" ]; then url="https://${2%%/*}/${2#*/}/"; else url="https://$slug.elmarhepp.de/"; fi
files=$(grep -rl --exclude-dir=.git --exclude-dir=node_modules --exclude=setup.sh --exclude=package-lock.json -E '__SLUG__|__PUBLIC_URL__' . )
for f in $files; do
  sed -i.bak -e "s|__PUBLIC_URL__|$url|g" -e "s|__SLUG__|$slug|g" "$f" && rm -f "$f.bak"
done
# package-lock.json trägt den Namen auch (zwei Stellen)
sed -i.bak "s|\"name\": \"__SLUG__\"|\"name\": \"$slug\"|g" package-lock.json && rm -f package-lock.json.bak
echo "Platzhalter ersetzt: Slug $slug, Adresse $url"
rm -- "$0"
