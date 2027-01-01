#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [[ ! -f run.sh ]]; then
  echo "ERROR: NeoForge server is not installed. Run ./install-linux.sh first." >&2
  exit 1
fi

if [[ ! -f eula.txt ]]; then
  echo "EULA file not found. Run 'bash run.sh' once to generate eula.txt, read the EULA, then decide whether to accept it." >&2
  exit 1
fi

if ! grep -Eiq '^eula=true$' eula.txt; then
  echo "EULA has not been accepted. Read eula.txt and set eula=true only if you agree." >&2
  exit 1
fi

bash run.sh nogui
