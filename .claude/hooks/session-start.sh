#!/bin/bash
set -euo pipefail

# Only run in remote (Claude Code on the web) environments
if [ "${CLAUDE_CODE_REMOTE:-}" != "true" ]; then
  exit 0
fi

# No package manager dependencies to install.
# Verify Node.js is available (required for lib/skills-core.js and opencode tests).
node --version > /dev/null
