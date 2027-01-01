#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PACK_DIR="$ROOT_DIR/pack"
DIST_DIR="$ROOT_DIR/dist"
PACK_VERSION="0.1.0-alpha.1"
NEOFORGE_VERSION="21.1.247"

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
    --neoforge-version "$NEOFORGE_VERSION" \
    --yes
fi

# Use both project ID and immutable version ID. Packwiz requires the project
# identifier even when an exact version ID is supplied.
add_modrinth() {
  local project_id="$1"
  local version_id="$2"
  if grep -R -q --include='*.pw.toml' "version = \"$version_id\"" "$PACK_DIR/mods"; then
    echo "Already locked: $project_id @ $version_id"
    return
  fi
  packwiz modrinth add --project-id "$project_id" --version-id "$version_id" --yes
}

# Core gameplay and required library.
add_modrinth "LNytGWDc" "UjX6dr61"   # Create 6.0.10+mc1.21.1
add_modrinth "oWaK0Q19" "demX2roU"  # Create Aeronautics 1.3.3+mc1.21.1
add_modrinth "T9PomCSv" "vmXpTRHT"  # Sable 2.0.7+mc1.21.1
add_modrinth "R2OftAxM" "xd71usVs"  # Farmer's Delight 1.3.5
add_modrinth "lWDHr9jE" "n4iyW7aB"  # Tectonic 3.0.28 NeoForge 21.1

# Conservative performance baseline.
add_modrinth "nmDcB62a" "sKWZJdbL"  # ModernFix 5.29.2+mc1.21.1
add_modrinth "uXXizFIs" "x7kQWVju"  # FerriteCore 7.0.3 NeoForge
add_modrinth "sk9rgfiA" "J7b96IEd"  # Embeddium 1.0.15+mc1.21.1, client only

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
