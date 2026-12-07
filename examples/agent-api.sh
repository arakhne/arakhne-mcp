#!/bin/sh
# The same shop without MCP: the agent API is plain HTTPS and JSON, no key.
# Search, look at one design, check delivery, then get the exact total. Nothing is ordered.
# Needs curl and jq.
#
#   sh examples/agent-api.sh
set -eu
API="${ARAKHNE_API_URL:-https://api.arakhne.in/agent/v1}"

echo "Search:"
curl -sS "$API/designs?q=moon&limit=3" | jq '.designs[] | {id, title, product, price_inr, url}'

ID=$(curl -sS "$API/designs?q=moon&limit=1" | jq -r '.designs[0].id')
DESIGN=$(curl -sS "$API/designs/$ID")
PRODUCT=$(echo "$DESIGN" | jq -r '.product')
COLOR=$(echo "$DESIGN" | jq -r '.default_color')
SIZE=$(echo "$DESIGN" | jq -r '.sizes_by_color[.default_color][0] // .sizes[0]')

echo "Design $ID on $PRODUCT, $COLOR, size $SIZE:"
echo "$DESIGN" | jq '{title, description, colors, sizes, mockups: .mockups[:2]}'

echo "Delivery to 600017:"
curl -sS "$API/delivery/600017" | jq .

echo "Quote, paid online:"
curl -sS -X POST "$API/quote" -H 'Content-Type: application/json' \
  -d "{\"items\":[{\"design_id\":$ID,\"product\":\"$PRODUCT\",\"color\":\"$COLOR\",\"size\":\"$SIZE\",\"qty\":1}],\"payment\":\"prepaid\"}" \
  | jq '{lines: [.lines[] | {title, size, unit_price_inr}], total_inr, orderable, code_required}'
