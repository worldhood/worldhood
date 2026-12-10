# worldhood.org: map for agents

- Product: static browser game (Vite + three.js); each player's browser runs the simulation, a CDN
  serves the files (docs/HOSTING.md). No game server, database or accounts.
- Folders: `src/` (engine, gameplay, `game-resilience.js` crash screen), `cities/` (per-city config),
  `extensions/<id>/` (map areas with maintainers), `public/data/` (built city packs, extension data),
  `scripts/` (data acquisition and build pipelines: owner-only), `tests/*.test.mjs` (node --test),
  `docs/` (VISION, GAMEPLAY, ADDING_A_CITY, BUILD_YOUR_CITY, EXTENDING, HOSTING, IDEAS...).
- Domains: worldhood.org (Cloudflare); opencitydrive.org (old name) still serves the game. Hosting is a
  static Cloudflare deployment of `dist/` (public/_headers sets caching); which project and whether a
  merge to main deploys automatically: unknown - ask the owner.
- GitHub: worldhood/worldhood (public). Ruleset "Protect main": pull request + `test` check + code-owner
  review (CODEOWNERS: every path). Workflows: test.yml (npm ci, npm test, npm run build), pr-media.yml
  (game-changing pull requests need a screenshot or clip in the description).
- Community: Discord server (managed by a setup script outside this repo), GitHub Discussions, issues.

## Verify
`bash agent/verify.sh`: owner-only path check (build, dependencies, scripts, governance), secret and
private-path grep, JSON parse, then the CI steps: npm ci, npm test (814 tests on 2026-12-10), npm run build.

## Where agent work goes
- Notes: `agent/memory/` (public). Drafts: `agent/drafts/`.
