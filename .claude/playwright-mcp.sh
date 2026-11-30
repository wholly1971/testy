#!/bin/sh
# Launch Playwright MCP. In Claude Code cloud containers, reuse the
# pre-installed Chromium; elsewhere, use Playwright's own browser.
if [ -z "$PLAYWRIGHT_MCP_EXECUTABLE_PATH" ] && [ -x /opt/pw-browsers/chromium ]; then
  export PLAYWRIGHT_MCP_EXECUTABLE_PATH=/opt/pw-browsers/chromium
  set -- --headless "$@"
fi
exec npx -y @playwright/mcp@0.0.86 --browser chromium "$@"
