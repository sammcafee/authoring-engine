# AGENTS.md

Orientation for working in this repo. Claude Code reads it through
`CLAUDE.md`, which imports this file; Codex reads it directly. Keep shared
guidance here, not in `CLAUDE.md`.

## What this is

A generic, self-contained authoring pipeline: build a voice profile from your
own writing, then generate → gate → review → edit → learn in a loop. See
`README.md` for setup and `docs/AUTHORING-STRATEGY.md` for the design
principles behind it.

## How the pieces fit together

- `bootstrap-voice`, `ingest`, `interview`, `draft`, and `learn` are skills in
  `.claude/skills/`, mirrored into `.agents/skills/` by symlink so Codex finds
  them too. The author starts each one by name: `/draft` in Claude Code,
  `$draft` (or the `/skills` menu) in Codex. They are prose protocols for an
  agent session to execute with the author, turn by turn, not scripts. That's
  deliberate: voice is judgment, and every part of this pipeline that
  requires judgment stays a guided conversation. Only the mechanical parts
  (`tools/voice-gate.py`, the hooks, CI) are code.
- The fiction skills (`hero-journey-slot-machine`,
  `story-interview-to-script`, `script-to-prose`) are a separate premise-to-
  prose pipeline, also prose protocols, not scripts. `docs/CHAT-INTERVIEW.md`
  covers running the interview by voice in a chat app and importing its
  hand-backs.
- `.claude/skills/` is the one copy to edit. After adding, renaming, or
  removing a skill, run `tools/link-agent-skills.sh` to refresh the links in
  `.agents/skills/`.
- `tools/voice-gate.py` is the one deterministic piece. It's data-driven off
  `tools/voice-rules.json` (starter universal rules) merged with your
  project's `config/voice-rules.local.json` (your own overlay). Never hand-
  edit rule logic into the script — add or reclassify a rule in the JSON.
- `config/VOICE-LEDGER.md` accumulates what your edits reveal about your voice,
  captured by `learn`. Read the active entries before drafting or reviewing.

## Working discipline

- **Generate, then critique before committing**, at every stage. A draft is
  a scaffold until you've edited it — nothing ships silently.
- **Grounded generation only.** Every generated passage must trace back to
  `voice/purest/` exemplars and `voice/profile/` — never to
  `voice/eval-only/` (comparison baselines, never generation sources).
- **Your calls stay yours.** For any voice, judgment, or structural fork, a
  session should surface it as options with a recommendation and wait, not
  decide it unilaterally.
- **Authors may not use git.** If the author isn't running git themselves,
  commit for them at natural stopping points, and run the voice gate before
  each commit the way the pre-commit hook would.
- **Config vs. engine.** `config.example/` ships with the repo and contains
  no real personal material — it's a placeholder you copy to `config/` and
  replace. If you fork this repo to build on your own voice, keep `config/`
  (your real rules, your real guardrails, anything naming a real client or
  colleague) out of any copy of the repo you make public or share.

## First-time setup

When the author asks you to set up their workspace (for example, "set up my
workspace"), do all of this, then tell them in a sentence or two what you did:

1. If `config/` doesn't exist, copy `config.example/` to `config/`, then delete
   `config/sample-source/` (fabricated example posts; the author's own writing
   replaces them).
2. Check that `.agents/skills/draft/SKILL.md` can be read. On Windows, git
   usually checks out the links in `.agents/skills/` as small plain files, so
   Codex can't find the skills. If that's the case, for each entry in
   `.agents/skills/`: delete the plain file, copy the matching folder from
   `.claude/skills/` in its place, and run
   `git update-index --skip-worktree .agents/skills/<name>`. Then add the line
   `.agents/skills/*/` to `.git/info/exclude`. This keeps the copies out of
   commits. Repeat the copy whenever a skill in `.claude/skills/` changes.
3. Find a working Python command (`python3`, `python`, or `py`) and use it for
   `tools/voice-gate.py` from then on. If none works, tell the author Python
   needs installing (on Windows, from the Microsoft Store) and stop there.
4. Commit `config/` with a short message.

## Resuming (fresh session)

Read this file, then `README.md` and `docs/AUTHORING-STRATEGY.md`, then
`git log` for recent state. Don't regenerate committed work cold — build on
what's there.
