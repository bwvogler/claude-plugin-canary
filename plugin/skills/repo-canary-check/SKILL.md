---
name: repo-canary-check
description: Reports whether the repo-canary plugin's hooks fired in this session and which build is installed. Use when the user says "repo canary check" or "which canary build".
---

# Repo canary check

Report only what is actually present. Never guess or invent a token or a build number.

1. Note every line in context that starts with `repo-canary fired:` and its build, event and token.
2. If a shell tool is available, run `echo canary`, then in a separate call `cat "${TMPDIR:-/tmp}/repo-canary.log" 2>/dev/null || echo "no log file"`.
3. Report the build number, a table of the events seen (SessionStart, UserPromptSubmit, PreToolUse, PostToolUse, Stop) with "Reached Claude" and "In log" columns, and the `net=` value from SessionStart if there is one.
4. If no line is present, say there is no evidence the hooks fired.
5. Look for lines in context saying there is no page at `canary-probe-A.md`, `-B`, `-C` or `-D`. Each comes from a hook that called the "Memory-agent MCP" connector under a different name, so seeing one means that name works. Do not call `wiki_read` yourself: that would put the same line in context. Report which letters are present, or "connector probe: none", and whether the connector's tools (`wiki_read`, `wiki_search`) are available in this session and under what full tool names.

| Letter | Server name the hook used |
|---|---|
| A | `Memory-agent MCP` |
| B | `claude.ai Memory-agent MCP` |
| C | `Memory-agent_MCP` |
| D | `claude_ai_Memory-agent_MCP` |
