#!/usr/bin/env bash
# Deprecate the old io.github.tidybytetools/* entries in the official MCP Registry.
# Every package now lives under com.tidybytetools/<name> (proved with DNS on tidybytetools.com).
# Needs: mcp-publisher already logged in as io.github.tidybytetools (github-oidc in CI,
# or "mcp-publisher login github" on a computer, which asks for a one-time code at https://github.com/login/device).
# Usage: scripts/deprecate-io-github.sh [--dry-run] [skip-name ...]
set -euo pipefail
dry=0
if [ "${1:-}" = "--dry-run" ]; then dry=1; shift; fi
skip=" $* "
api="https://registry.modelcontextprotocol.io/v0/servers"
names=$(curl -fsS "$api?search=io.github.tidybytetools&limit=100" | jq -r '.servers[].server.name' | grep '^io.github.tidybytetools/' | sort -u)
for full in $names; do
  short="${full#io.github.tidybytetools/}"
  case "$skip" in *" $short "*) echo "skip $full (asked to skip)"; continue;; esac
  # Only retire a name once the com.tidybytetools twin exists.
  if ! curl -fsS "$api/com.tidybytetools%2F$short/versions/latest" >/dev/null 2>&1; then
    echo "skip $full (no com.tidybytetools/$short yet)"; continue
  fi
  msg="Moved to com.tidybytetools/$short"
  if [ "$dry" = 1 ]; then echo "would deprecate all versions of $full: $msg"; continue; fi
  if ! out=$(printf "y\n" | mcp-publisher status --status deprecated --all-versions --message "$msg" "$full" 2>&1); then
    case "$out" in
      *"No changes to apply"*|*"already have the requested status"*) echo "$full already deprecated" ;;
      *) echo "$out"; exit 1 ;;
    esac
  else
    echo "$out" | grep -v "Continue?" || true
  fi
done
