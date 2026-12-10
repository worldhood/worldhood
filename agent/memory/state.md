# State (rewrite every run so it is true tomorrow)

Last updated: 2026-12-10 (seeded at onboarding)

- Live at worldhood.org (static, Cloudflare); renamed from Open City Drive on 2026-10-09, public since
  2026-10-10.
- Playable: Helsinki (with connected extensions) and Tampere; Copenhagen and Oulu are drafts
  (Oulu handover #68).
- CI (test.yml) green on main: npm ci, 814 tests, build pass in a fresh clone (2026-12-10). Local
  checkouts with stale node_modules can fail the build (missing meshoptimizer) and some tests.
- Morning report sees pixel views, Search Console, traffic sources. Not seen: Discord activity, GitHub
  stars/forks/contributors, Cloudflare RUM.

## Backlog (priority order)
1. (no saved requests from Slack at onboarding)
2. Crash "The game stopped" on a Pixel phone with Chrome in Helsinki before the game starts (open since
   2026-12-07). PR #72 now shows the error text under the message; next step = the error text from that
   phone, then fix the real cause. Not reproducible in emulated devices.
3. Open bugs #57-61 (traffic, scooters, cyclists).
4. Needs the owner: goals (inbox 1) and how agent changes reach main (inbox 2).
5. Org 2FA requirement must be set in the GitHub web UI (owner only).
