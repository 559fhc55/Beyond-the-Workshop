#!/usr/bin/env bash
set -euo pipefail

NEOFORGE_VERSION="21.1.247"
INSTALLER="neoforge-${NEOFORGE_VERSION}-installer.jar"
INSTALLER_URL="https://maven.neoforged.net/releases/net/neoforged/neoforge/${NEOFORGE_VERSION}/${INSTALLER}"
BOOTSTRAP="packwiz-installer-bootstrap.jar"
BOOTSTRAP_URL="https://github.com/packwiz/packwiz-installer-bootstrap/releases/download/v0.0.3/${BOOTSTRAP}"
PACK_URL="https://raw.githubusercontent.com/559fhc55/Beyond-the-Workshop/030622f44a12f25c0a1c845ba8758c3cc8941889/pack/pack.toml"

if ! command -v java >/dev/null 2>&1; then
  echo "ERROR: Java 21 (64-bit) is required." >&2
  exit 1
fi
JAVA_VERSION="$(java -version 2>&1 | head -n 1)"
if [[ "$JAVA_VERSION" != *'"21.'* ]]; then
  echo "ERROR: Java 21 is required. Detected: $JAVA_VERSION" >&2
  exit 1
fi
if ! command -v curl >/dev/null 2>&1; then
  echo "ERROR: curl is required." >&2
  exit 1
fi

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

echo "Downloading official NeoForge ${NEOFORGE_VERSION} installer..."
curl -fL --retry 3 "$INSTALLER_URL" -o "$INSTALLER"

echo "Installing NeoForge dedicated server..."
java -jar "$INSTALLER" --installServer

echo "Downloading official Packwiz Installer Bootstrap v0.0.3..."
curl -fL --retry 3 "$BOOTSTRAP_URL" -o "$BOOTSTRAP"

echo "Installing pinned server/common mod list from the project..."
java -jar "$BOOTSTRAP" -g -s server "$PACK_URL"

echo
echo "Alpha server installation completed."
echo "Next: run 'bash run.sh' once, read eula.txt, and only set eula=true if you agree to the Minecraft EULA."
echo "Then copy server.properties.example to server.properties and run ./start-linux.sh."
