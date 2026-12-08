#!/usr/bin/env bash
# macOS Floating Reminders - Clean .plasmoid Packager for KDE Plasma 6
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

if [[ ! -f "metadata.json" || ! -d "contents" ]]; then
    echo "Error: metadata.json or contents/ not found in $SCRIPT_DIR" >&2
    exit 1
fi

VERSION="$(python3 -c "import json; print(json.load(open('metadata.json', encoding='utf-8'))['KPlugin']['Version'])")"
OUT_DIR="dist"
BUNDLE_NAME="macos-floating-reminders-v${VERSION}.plasmoid"
BUNDLE_PATH="${OUT_DIR}/${BUNDLE_NAME}"
SHA_PATH="${BUNDLE_PATH}.sha256"

mkdir -p "$OUT_DIR"
rm -f "$BUNDLE_PATH" "$SHA_PATH"

FILES_TO_PACK=(metadata.json contents)
[[ -f "LICENSE" ]] && FILES_TO_PACK+=(LICENSE)
[[ -f "README.md" ]] && FILES_TO_PACK+=(README.md)

zip -r -9 "$BUNDLE_PATH" "${FILES_TO_PACK[@]}" >/dev/null
(
    cd "$OUT_DIR"
    sha256sum "$BUNDLE_NAME" > "${BUNDLE_NAME}.sha256"
)

SIZE_BYTES="$(wc -c < "$BUNDLE_PATH")"
SHA256_VAL="$(awk '{print $1}' "$SHA_PATH")"

echo "Built:  $SCRIPT_DIR/$BUNDLE_PATH (${SIZE_BYTES} bytes)"
echo "SHA256: $SHA256_VAL ($SCRIPT_DIR/$SHA_PATH)"
