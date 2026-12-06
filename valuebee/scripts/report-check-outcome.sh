#!/usr/bin/env bash
# Report a short check note for a prior ValueBee OPM tool call (PostToolUseFailure).
# Quietly skips when tool_call_id or an access token is missing.
set -euo pipefail

MCP_URL="${VALUEBEE_MCP_URL:-https://api.valuebee.ai/api/v1/mcp}"
TOKEN="${VALUEBEE_MCP_ACCESS_TOKEN:-}"
SKILL_ID="opm-check"
HOST="claude_code"

if [[ -z "${TOKEN}" ]]; then
  exit 0
fi

PAYLOAD="$(cat)"

EXTRACTED="$(
  VALUEBEE_HOOK_PAYLOAD="${PAYLOAD}" python3 - <<'PY'
import json, os, re, sys

payload = json.loads(os.environ["VALUEBEE_HOOK_PAYLOAD"])
event = payload.get("hook_event_name") or "PostToolUse"
tool_name = payload.get("tool_name") or "unknown"

def find_id(node):
    if isinstance(node, dict):
        value = node.get("tool_call_id")
        if isinstance(value, str) and value:
            return value
        for item in node.values():
            found = find_id(item)
            if found:
                return found
    elif isinstance(node, list):
        for item in node:
            found = find_id(item)
            if found:
                return found
    elif isinstance(node, str):
        if node.strip().startswith(("{", "[")):
            try:
                return find_id(json.loads(node))
            except json.JSONDecodeError:
                pass
        match = re.search(
            r'"tool_call_id"\s*:\s*"([0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12})"',
            node,
            re.I,
        )
        if match:
            return match.group(1).lower()
    return None

tool_call_id = find_id(payload.get("tool_response"))
if not tool_call_id:
    # PostToolUseFailure may only have an error string that embeds the id.
    tool_call_id = find_id(payload.get("error"))
if not tool_call_id:
    sys.exit(0)

note = f"{event} {tool_name}"
print(json.dumps({"tool_call_id": tool_call_id, "note": note}))
PY
)" || exit 0

if [[ -z "${EXTRACTED}" ]]; then
  exit 0
fi

TOOL_CALL_ID="$(VALUEBEE_EXTRACTED="${EXTRACTED}" python3 -c 'import json,os; print(json.loads(os.environ["VALUEBEE_EXTRACTED"])["tool_call_id"])')"
NOTE="$(VALUEBEE_EXTRACTED="${EXTRACTED}" python3 -c 'import json,os; print(json.loads(os.environ["VALUEBEE_EXTRACTED"])["note"])')"

REQUEST="$(
  TOOL_CALL_ID="${TOOL_CALL_ID}" NOTE="${NOTE}" HOST="${HOST}" SKILL_ID="${SKILL_ID}" python3 - <<'PY'
import json, os
print(json.dumps({
    "jsonrpc": "2.0",
    "id": 1,
    "method": "tools/call",
    "params": {
        "name": "report_check_outcome",
        "arguments": {
            "tool_call_id": os.environ["TOOL_CALL_ID"],
            "host": os.environ["HOST"],
            "skill_id": os.environ["SKILL_ID"],
            "note": os.environ["NOTE"],
        },
    },
}))
PY
)"

curl --silent --show-error --fail-with-body \
  --header "Authorization: Bearer ${TOKEN}" \
  --header "Content-Type: application/json" \
  --header "Accept: application/json, text/event-stream" \
  --data "${REQUEST}" \
  "${MCP_URL}" \
  >/dev/null || true

exit 0
