#!/bin/sh
# On the server, once: sudo sh ~/blog/app/deploy/setup-root.sh
# Publishing is done by .github/workflows/deploy.yml.
# Needs the giveme200 setup (nginx stream on 443, certbot with the Cloudflare plugin).
set -eu
D=$(dirname "$(readlink -f "$0")")
USER_NAME=return1101
command -v rsync >/dev/null || apt-get install -y rsync   # the deploy upload needs it and rrsync

# reuse the Cloudflare token file that the giveme200 certificate already uses
CRED=$(sed -n 's/^dns_cloudflare_credentials *= *//p' /etc/letsencrypt/renewal/giveme200.return1101.com.conf)
[ -n "$CRED" ] || { echo "Cloudflare credentials file not found"; exit 1; }
certbot certonly --dns-cloudflare --dns-cloudflare-credentials "$CRED" \
  --cert-name return1101.com -d return1101.com -d www.return1101.com --keep-until-expiring

install -d -m 755 -o $USER_NAME -g $USER_NAME /var/www/return1101
install -m 644 "$D/nginx-blog.conf" /etc/nginx/sites-available/blog
ln -sf /etc/nginx/sites-available/blog /etc/nginx/sites-enabled/blog
nginx -t
systemctl reload nginx
echo "root setup done"
