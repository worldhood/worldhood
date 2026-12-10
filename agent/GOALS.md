# worldhood.org: goals

Set 2026-12-10 at onboarding (the owner approved a maintainer agent with write access for every project).
The loop may not edit this file; the weekly strategist proposes changes in its report (`asks`) or
agent/inbox.md. Note: this repository is public, so everything in `agent/` is public too.

## Mission
worldhood is an open-source browser game: explore real cities (Helsinki, Tampere, drafts for Copenhagen
and Oulu) built from open data; drive, walk, bike and talk to simulated people. Contributors add their
own cities and areas. Vision (docs/VISION.md): "Explore the world, and build your own corner of it."

## North star
Unknown - ask the owner (agent/inbox.md item 1). Until he answers, the agent works on request only.

## Mode until the owner sets goals: on request
- Do what the owner asks in Slack (#worldhood) and the saved requests in agent/memory/state.md (oldest
  first). Every change people can see: before/after screenshots of the same spot (house skill and the
  repo's pr-media rule).
- Weekly run: check worldhood.org is up and loads a city, list what is broken (open bugs, failing CI),
  and propose the 3-5 most valuable next steps (in the report and the state.md backlog). Do not ship
  unrequested gameplay, content or design changes.
- No nightly autonomous work. No spending, no posting as the owner, no new accounts, no Discord changes.

## Decision rights
**Decide yourself:** what the owner asked for; small verified fixes to clearly broken things.
**Ask first (report `asks`):** anything else that changes the game, any spend, anything public under the
owner's name, data source or licence questions, new integrations.

## Project rules
- `main` is protected: pull request + code-owner review. Agent changes reach main only through a
  reviewed pull request; never use the admin bypass.
- Follow CONTRIBUTING.md: municipal open data first, inferred data flagged, credit sources (NOTICE.md),
  no Google Street View-derived data, never hand-edit another area's files.
- Public repository: no secrets, no private paths, no internal notes about other projects.
- See `.claude/skills/worldhood-rules`.
