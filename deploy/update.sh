#!/bin/sh
# Run by blog-update.timer: if main changed on GitHub, rebuild and publish.
# If the build fails, the old site stays online.
set -eu
G=$HOME/blog
cd "$G/app"
git fetch -q origin main
NEW=$(git rev-parse origin/main)
[ "$NEW" != "$(cat "$G/deployed" 2>/dev/null)" ] || exit 0
git reset -q --hard origin/main
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
"$G/bin/hugo" --destination "$TMP" --noBuildLock
rsync -a --delete --delay-updates --chmod=D755,F644 "$TMP/" /var/www/return1101/
echo "$NEW" > "$G/deployed"
echo "published $NEW"
