#!/usr/bin/env bash
# Deploy the built site to the VPS that serves me.kpleitez.dev.
#
# How production works (see /opt/website/README.md on the VPS):
#   Cloudflare -> Traefik (/opt/traefik) -> container `website` from the
#   Compose project /opt/stacks/website/compose.yaml (symlinked from
#   /opt/website/compose.yaml). The container is plain nginx serving dist/.
#
# This script:
#   1. copies the source context to ~/website-releases/<tag>/src on the VPS,
#   2. builds the multi-stage image there (node -> nginx, x86_64 native),
#   3. points the Compose file at the new tag and restarts the service,
#   4. checks the site answers; on failure it restores the previous tag.
#
# No Node or pnpm is needed on the host: the build happens inside Docker.
#
# Rollback by hand: set `image:` in /opt/stacks/website/compose.yaml back to
# the previous tag (printed below) and run
#   docker compose -f /opt/website/compose.yaml up -d --wait
#
# Usage: scripts/deploy-vps.sh [ssh-host]    (default: ovhcloud-vps-1)

set -euo pipefail

HOST="${1:-ovhcloud-vps-1}"
COMPOSE_FILE="/opt/stacks/website/compose.yaml"
COMPOSE_LINK="/opt/website/compose.yaml"
DOMAIN="me.kpleitez.dev"

cd "$(git rev-parse --show-toplevel)"

if [[ -n "$(git status --porcelain)" ]]; then
	echo "Working tree has uncommitted changes; commit or stash them first." >&2
	exit 1
fi

TAG="$(date -u +%Y%m%d-%H%M)-$(git rev-parse --short HEAD)"
RELEASE_DIR="website-releases/${TAG}"

echo "==> Uploading source context (${TAG})"
COPYFILE_DISABLE=1 tar --no-xattrs \
	--exclude='.git' --exclude='node_modules' --exclude='dist' \
	--exclude='.agents' --exclude='.atl' --exclude='.claude' \
	--exclude='.vscode' --exclude='.impeccable' --exclude='.DS_Store' \
	-czf - . | ssh "$HOST" "mkdir -p ~/${RELEASE_DIR}/src && tar -xzf - -C ~/${RELEASE_DIR}/src"

echo "==> Building image on ${HOST}"
ssh "$HOST" bash -s -- "$TAG" "$RELEASE_DIR" "$COMPOSE_FILE" "$COMPOSE_LINK" "$DOMAIN" <<'REMOTE'
set -euo pipefail
TAG="$1"; RELEASE_DIR="$2"; COMPOSE_FILE="$3"; COMPOSE_LINK="$4"; DOMAIN="$5"
cd ~/"$RELEASE_DIR"/src

docker build --platform linux/amd64 --quiet -t "personal-website:${TAG}" .

PREVIOUS="$(sed -n 's/^[[:space:]]*image:[[:space:]]*//p' "$COMPOSE_FILE" | head -1)"
echo "Previous image: ${PREVIOUS}"
cp "$COMPOSE_FILE" ~/"$RELEASE_DIR"/compose.yaml.before

sed -i "s#^\([[:space:]]*image:[[:space:]]*\).*#\1personal-website:${TAG}#" "$COMPOSE_FILE"

rollback() {
	echo "!! Deploy failed; restoring ${PREVIOUS}" >&2
	cp ~/"$RELEASE_DIR"/compose.yaml.before "$COMPOSE_FILE"
	docker compose -f "$COMPOSE_LINK" up -d --wait
	exit 1
}

docker compose -f "$COMPOSE_LINK" up -d --wait || rollback

for path in / /es/ /robots.txt /sitemap-index.xml; do
	curl -fsS -o /dev/null "http://127.0.0.1:18080${path}" || rollback
done
curl -fsS -o /dev/null --resolve "${DOMAIN}:443:127.0.0.1" "https://${DOMAIN}/" || rollback

echo "Now serving personal-website:${TAG} (previous: ${PREVIOUS})"
REMOTE

echo "==> Checking https://${DOMAIN}/ from here"
# Cloudflare puede devolver 403/429 de forma transitoria a curl; reintentar.
curl -fsS --retry 3 --retry-delay 2 -o /dev/null \
	-w "%{http_code} https://${DOMAIN}/\n" "https://${DOMAIN}/"
curl -fsS --retry 3 --retry-delay 2 -o /dev/null \
	-w "%{http_code} https://${DOMAIN}/es/\n" "https://${DOMAIN}/es/"
echo "Done. If Cloudflare still shows the old page, purge its cache for ${DOMAIN}."
