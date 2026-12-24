#!/usr/bin/env bash
# Tool names in the published docs must match listing/tools.json (and the live server, when it answers without a login).
set -euo pipefail
docs=$(curl -fsSL https://ipages.ai/docs/mcp.md | grep -o '^| `[a-z_]*`' | tr -d '|` ' | sort -u)
snap=$(jq -r '.tools[].name' listing/tools.json | sort -u)
rc=0
if ! diff <(echo "$snap") <(echo "$docs"); then echo "::error::docs tool list differs from listing/tools.json (< snapshot, > docs)"; rc=1; fi
code=$(curl -s -o /tmp/live.json -w '%{http_code}' -X POST https://api.ipages.ai/mcp \
  -H 'Content-Type: application/json' -H 'Accept: application/json, text/event-stream' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list"}')
if [ "$code" = 200 ]; then
  live=$(grep -o '"name":"[a-z_]*"' /tmp/live.json | sed 's/"name":"//;s/"//' | sort -u)
  diff <(echo "$snap") <(echo "$live") || { echo "::error::live server tools differ from listing/tools.json"; rc=1; }
else
  echo "::notice::live tools/list needs a login (HTTP $code): skipped; compared docs with the snapshot only"
fi
exit $rc
