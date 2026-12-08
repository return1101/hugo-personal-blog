#!/bin/sh
# On the server, as return1101 (no sudo), after setup-root.sh: sh ~/blog/app/deploy/setup-user.sh
# Run again only if something in deploy/ changes.
set -eu
D=$(dirname "$(readlink -f "$0")")
G=$HOME/blog
V=0.165.0   # same Hugo as on the laptop

case $(dpkg --print-architecture) in
  amd64) SUM=5c3a37a5450b3e386e5b75a87a790fea2d04a796d75e171216c80ef48a32b432 ;;
  arm64) SUM=65c9fdd75e82d5f1eaf565f6e9fede6c0ceecaa267798e10c73068986996b77d ;;
  *) echo "unsupported architecture"; exit 1 ;;
esac
A=hugo_${V}_linux-$(dpkg --print-architecture).tar.gz
mkdir -p "$G/bin" "$HOME/.config/systemd/user"
curl -fsSL -o "$G/$A" "https://github.com/gohugoio/hugo/releases/download/v$V/$A"
echo "$SUM  $G/$A" | sha256sum -c -
tar -xzf "$G/$A" -C "$G/bin" hugo
rm "$G/$A"

# copies, so a push cannot change what the server runs without this script
install -m 755 "$D/update.sh" "$G/update.sh"
install -m 644 "$D/blog-update.service" "$D/blog-update.timer" "$HOME/.config/systemd/user/"
systemctl --user daemon-reload
systemctl --user enable --now blog-update.timer
rm -f "$G/deployed"
systemctl --user start blog-update.service
echo "user setup done"
