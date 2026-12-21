#!/bin/bash
# One-time setup, run on the Mac that holds the release key:
#   bash <(curl -fsSL https://raw.githubusercontent.com/KuroshioLabsCo/kuroshio/main/scripts/setup-release-secrets.sh)
# Copies the signing key into this repo's encrypted Actions secrets and gives the release
# workflow read-only access to the app code. Nothing is printed or written elsewhere.
set -euo pipefail

KEYS="$HOME/.kuroshio-keys"
PROPS="$KEYS/keystore.properties"
RELEASE_REPO="KuroshioLabsCo/kuroshio"
APP_REPO="danielweipinglee/road-shield"

[ -f "$PROPS" ] || { echo "Not found: $PROPS"; exit 1; }
command -v gh >/dev/null || { echo "Install the GitHub CLI first: brew install gh"; exit 1; }
gh auth status >/dev/null 2>&1 || gh auth login

prop() { grep -E "^$1[[:space:]]*=" "$PROPS" | head -1 | cut -d= -f2- | sed 's/^[[:space:]]*//;s/[[:space:]]*$//'; }

STORE="$(prop storeFile)"
STORE="${STORE/#\~/$HOME}"
if [ ! -f "$STORE" ]; then
  # Relative paths are resolved against the keys folder.
  [ -f "$KEYS/$STORE" ] && STORE="$KEYS/$STORE" || { echo "Keystore not found: $STORE"; exit 1; }
fi

echo "Uploading signing secrets to $RELEASE_REPO..."
base64 -i "$STORE" | tr -d '\n' | gh secret set KEYSTORE_BASE64 -R "$RELEASE_REPO"
printf %s "$(prop storePassword)" | gh secret set KEYSTORE_PASSWORD -R "$RELEASE_REPO"
printf %s "$(prop keyAlias)" | gh secret set KEY_ALIAS -R "$RELEASE_REPO"
printf %s "$(prop keyPassword)" | gh secret set KEY_PASSWORD -R "$RELEASE_REPO"

echo "Adding a read-only deploy key on $APP_REPO..."
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
ssh-keygen -t ed25519 -N "" -C "kuroshio-release-workflow" -f "$TMP/key" -q
gh repo deploy-key add "$TMP/key.pub" -R "$APP_REPO" -t "Kuroshio release workflow (read-only)"
gh secret set ROAD_SHIELD_DEPLOY_KEY -R "$RELEASE_REPO" < "$TMP/key"

echo "Done. Releases can now be built from the Actions tab of $RELEASE_REPO."
