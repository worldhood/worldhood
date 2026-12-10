#!/usr/bin/env bash
# Hard gate run by the agent harness before a change is pushed. Mirrors the repo's CI (test.yml):
# npm ci, npm test, npm run build. Fresh clone, no secrets.
# Note: main is protected (pull request + code-owner review), so agent changes reach main only
# through a reviewed pull request.
set -euo pipefail
cd "$(dirname "$0")/.."
BASE=$(git rev-parse origin/main 2>/dev/null || git rev-parse HEAD~1)
CHANGED=$(git diff --name-only "$BASE"..HEAD)

# 1. owner-only (CODEOWNERS "sensitive"): build, dependencies, automation, governance
OWNER='^(\.github/|package\.json$|package-lock\.json$|scripts/|vite\.config\.|LICENSE$|NOTICE\.md$|GOVERNANCE\.md$|SECURITY\.md$|CODE_OF_CONDUCT\.md$)'
if echo "$CHANGED" | grep -qE "$OWNER"; then
  echo "needs Lasse's approval (owner-only files changed):"; echo "$CHANGED" | grep -E "$OWNER"; exit 1
fi

# 2. public repo: no secrets, no private paths in added lines
if git diff "$BASE"..HEAD | grep -E '^\+' | grep -qE 'sk-ant-|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY|/Users/[a-z]+/|discord(app)?\.com/api/webhooks/'; then
  echo "secret-looking string or private path in the change (this repository is public)"; exit 1
fi

# 3. data files parse
for f in $(echo "$CHANGED" | grep -E '\.json$' || true); do [ -f "$f" ] && node -e "JSON.parse(require('fs').readFileSync(process.argv[1],'utf8'))" "$f"; done

# 4. same as CI
[ -d node_modules ] || npm ci --ignore-scripts --no-audit --no-fund >/dev/null
npm test >/tmp/worldhood-verify-test.log 2>&1 || { tail -40 /tmp/worldhood-verify-test.log; echo "tests failed"; exit 1; }
grep -E '^(# |ℹ )(tests|pass|fail) ' /tmp/worldhood-verify-test.log || true
npm run build >/tmp/worldhood-verify-build.log 2>&1 || { tail -40 /tmp/worldhood-verify-build.log; exit 1; }
test -f dist/index.html
echo "verify ok"
