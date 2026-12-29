#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR/.."

RAR_BIN="/e/winrar/Rar.exe" # Path to WINRAR executable
if [[ ! -f "$RAR_BIN" ]]; then
    echo "[ERROR] Incorrect WinRAR path." >&2
    exit 1
else
    echo "Found rar_bin $RAR_BIN."
fi

MANIFEST="./src/manifest.json"
if [[ ! -f "$MANIFEST" ]]; then
    echo "[ERROR] $MANIFEST not found." >&2
    exit 1
else
    echo "Found manifest $MANIFEST."
fi

NAME=$(powershell.exe -NoProfile -Command "(Get-Content '$MANIFEST' -Raw | ConvertFrom-Json).Name" | tr -d '\r')
VERSION=$(powershell.exe -NoProfile -Command "(Get-Content '$MANIFEST' -Raw | ConvertFrom-Json).Version" | tr -d '\r')
if [[ -z "$NAME" || -z "$VERSION" ]]; then
    echo "[ERROR] Could not extract 'Name' or 'Version' from $MANIFEST." >&2
    exit 1
else
    echo "Found name $NAME."
    echo "Found version $VERSION."
fi

TARGET_DIR="${NAME}_v${VERSION}"
if [[ -f "./releases/${TARGET_DIR}.rar" ]]; then
    echo "[ERROR] A release already exists in version $VERSION. Please update version." >&2
    exit 1
fi

cp -r "./src" "./$TARGET_DIR"
rm "./$TARGET_DIR/config.json"
mv -uv "./$TARGET_DIR/config_default.json" "./$TARGET_DIR/config.json"
"$RAR_BIN" a -r "./releases/${TARGET_DIR}.rar" "./$TARGET_DIR" > ./logs.txt
rm -rf "./$TARGET_DIR"

git add .
git commit -m "Release v${VERSION}"
git push origin develop
git checkout main
git pull origin main
git merge develop
git push origin main
git checkout develop

echo "Done!"