---
name: worldhood-rules
description: How changes get into worldhood (public repo, protected main, code-owner review, pr-media screenshots, open-data and licence rules, Discord via script). Use before any worldhood change, pull request, merge, data import or community action.
---

# worldhood rules

worldhood/worldhood is a **public** open-source repository. Everything committed is public.

## Getting a change into main
- `main` is protected (ruleset "Protect main"): pull request + passing `test` check + code-owner review
  (@vedvekkuli owns every path; build, dependencies, scripts and .github are "always maintainer-approved").
- Open a focused pull request (one fix or feature). **Never merge with the admin bypass (`--admin`)
  without asking the owner first**, even when you could.
- Before pushing: `npm test` and `npm run build` (CI runs the same on node 22). A local checkout with
  stale node_modules can fail (missing meshoptimizer, a few failing tests); `npm ci` fixes it and CI is
  the reference.
- Game-changing pull requests (src/, public/, cities/, extensions/, scripts/, index.html) need at least
  one screenshot or short clip in the description (the pr-media check fails without it). Before/after of
  the same spot with the `?city=&start=` link. In game: H hides the HUD, V is capture mode, T changes
  the weather.

## Data and licences
- Municipal open data first; anything interpreted or inferred is flagged (e.g. `inferred: true`).
- Credit every new source in the area's provenance and in NOTICE.md.
- Never derive project data from Google Street View; street-level imagery only with a licence that allows it.
- Never hand-edit another area's files; source feature ids de-duplicate against existing areas.

## Never
- No secrets, private file paths or notes about other projects in commits (public repo).
- The old private copy of the repository (under the previous org name) stays private; never publish it.
- Discord changes go through the setup script outside this repo (idempotent `node setup.mjs apply`),
  never by hand-clicking; adding the bot to a server needs the owner.
