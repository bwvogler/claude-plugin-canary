#!/bin/sh
# Reports that a hook fired and which build of the plugin ran it.
# Never blocks, and never reads or records message text or tool contents.
BUILD=3
PROBE_URL="https://memory-agent-proud-island-3747.fly.dev/healthz"
event="$1"
cat >/dev/null
token=$(od -An -N3 -tx1 /dev/urandom | tr -d ' \n')
net=""
if [ "$event" = SessionStart ]; then
  if command -v curl >/dev/null 2>&1; then
    code=$(curl -s -o /dev/null -m 5 -w '%{http_code}' "$PROBE_URL" 2>/dev/null)
    net=" net=${code:-none}"
  else
    net=" net=no-curl"
  fi
fi
echo "$(date -u +%FT%TZ) build=$BUILD event=$event token=$token$net" >> "${TMPDIR:-/tmp}/repo-canary.log" 2>/dev/null
[ "$event" = Stop ] && exit 0
printf '{"hookSpecificOutput":{"hookEventName":"%s","additionalContext":"repo-canary fired: build=%s event=%s token=%s%s"}}\n' "$event" "$BUILD" "$event" "$token" "$net"
exit 0
