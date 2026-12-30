#!/usr/bin/env bash
# Lukie Games Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/lukiegames/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.lukiegames.com/Zelda-Twilight-Princess-Gamecube-Game.html
