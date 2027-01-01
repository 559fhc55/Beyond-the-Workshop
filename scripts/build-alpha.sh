#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACK_DIR="$ROOT_DIR/pack"
DIST_DIR="$ROOT_DIR/dist"
PACK_VERSION="0.1.0-alpha.1"

command -v packwiz >/dev/null 2>&1 || {
  echo "ERROR: packwiz CLI is required. Install it with: go install github.com/packwiz/packwiz@latest" >&2
  exit 127
}

mkdir -p "$PACK_DIR" "$DIST_DIR" "$PACK_DIR/mods"

cd "$PACK_DIR"

if [[ ! -f pack.toml ]]; then
  packwiz init \
    --name "Beyond the Workshop" \
    --author "559fhc55" \
    --version "$PACK_VERSION" \
    --mc-version "1.21.1" \
    --modloader "neoforge" \
    --neoforge-version "21.1.247" \
    --yes
fi

# Do not float versions. Every entry is pinned to a reviewed Modrinth version ID.
# Aeronautics requires both Create and Sable; they are installed explicitly.
packwiz modrinth add create --version-id "UjX6dr61" --yes
packwiz modrinth add create-aeronautics --version-id "demX2roU" --yes
packwiz modrinth add sable --version-id "vmXpTRHT" --yes
packwiz modrinth add farmers-delight --version-id "xd71usVs" --yes
packwiz modrinth add tectonic --version-id "n4iyW7aB" --yes

# Conservative optimization baseline. Embeddium is client-side; the other
# two are common performance/memory candidates. No overlapping renderer stack.
packwiz modrinth add modernfix --version-id "sKWZJdbL" --yes
packwiz modrinth add ferrite-core --version-id "x7kQWVju" --yes
packwiz modrinth add embeddium --version-id "J7b96IEd" --yes

packwiz refresh

OUTPUT="$DIST_DIR/Beyond-the-Workshop-$PACK_VERSION.mrpack"
packwiz modrinth export --output "$OUTPUT"

if [[ ! -s "$OUTPUT" ]]; then
  echo "ERROR: Packwiz export did not create a non-empty .mrpack." >&2
  exit 1
fi

(
  cd "$DIST_DIR"
  sha256sum "$(basename "$OUTPUT")" > "$(basename "$OUTPUT").sha256"
)

echo "Built: $OUTPUT"
