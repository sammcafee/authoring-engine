# authoring-engine

A self-contained, voice-gated writing pipeline for [Claude Code](https://claude.com/claude-code)
or [Codex](https://openai.com/codex/).
Point it at a body of your own writing, and it builds a profile of your
voice, then runs a generate → gate → review → edit → learn loop for new
pieces, so each one starts a little closer to how you actually write.

It's a generic mechanism, not tied to any particular author, subject, or
publishing format — the repo ships with fabricated example material so you
can run the whole loop end to end before pointing it at your own writing.

## Background

I'm [Sam McAfee](https://startuppatterns.com). I built this to write my book *[The Mindful Product Company](https://mindfulproductcompany.com)*, with AI doing the labor and me doing the judgment: the machine extracts, sorts, drafts, checks, and keeps the books, and I supply the voice and make every call. Nothing shipped until I'd edited it. I'm using the same engine for my next book.

Some of what I use stays private, because it holds my own writing and unpublished work: my voice core (the samples, rules, and edit log my drafts are grounded in) and my book repositories, including the print, Kindle, and audiobook toolchain I built for that book. You don't need any of it. The engine walks you through building your own voice profile from your own writing.

What you can use it for:

- **A non-fiction book from nothing.** `/interview` gets the book out of your head, by text or by voice in a chat, and `/draft` builds it chapter by chapter.
- **A book from an existing manuscript or archive.** `/ingest` sorts what you've already written, and `/draft` rebuilds it in your voice, bottom-up.
- **Shorter pieces** (posts, essays, newsletters), drafted one at a time against your voice profile.
- **Fiction**, from a premise to a script to prose, with the fiction skills.

Whatever you write, the voice gate checks each draft for the tells of AI prose, and `/learn` turns your edits into rules, so each draft starts closer to how you write.

## What it does

- **`/bootstrap-voice`** — analyze a corpus of your own writing (a folder, or
  material filed by `/ingest`) and produce a voice profile: what your writing
  actually does, its sentence-level habits, its structure, and the patterns
  that should never appear in generated output.
- **`/interview`**: for a non-fiction book with no existing manuscript:
  interview you to build a book brief, a chapter map, and each chapter's
  Stage 1 raw statements (plus stories, evidence, and a controversy pass),
  ready for `/draft` long-form to pick up at Stage 2. Also fills gaps in an
  existing manuscript.
- **`/ingest`** — pull new source material into a categorized, deduped intake
  queue, from a local folder or a git repo — no cloud connector required.
- **`/draft`** — generate a scaffold grounded in your voice profile, run it
  through the deterministic gate, give it one review pass, and hand it off
  for your edit. Short-form (one post) and long-form (bottom-up through
  raw-statements → clusters → skeleton → draft) modes.
- **`tools/voice-gate.py`** — a dependency-free, line-anchored scanner for
  mechanical voice tells (em-dashes, recognized AI-tell words, banned
  phrases). Hard fails block a commit; advisories just flag for your
  judgment. Rules are data (`tools/voice-rules.json` + your project's
  `config/voice-rules.local.json` overlay), not code, so tuning them never
  means touching the script.
- **`/learn`** — after you've edited a batch of drafts, diff each one against
  its frozen original, infer what the edit reveals, and append it to
  `config/VOICE-LEDGER.md`.

Two more pieces sit alongside the main loop:

- **Interviewing by voice in a chat.** Claude Code and Codex have no voice
  mode, so `docs/CHAT-INTERVIEW.md` is a kit for running the interview in a
  claude.ai or ChatGPT Project by voice, then importing what it captured into your repo when
  you're ready to draft.
- **Fiction skills**, a separate pipeline from premise
  to prose:
  - **`hero-journey-slot-machine`** spins Hero's Journey reels (hero, guide,
    shadow, boon, and so on) into a story premise, saved as `story-seed.md`.
  - **`story-interview-to-script`** interviews you about your story, with or
    without a seed, and produces a story bible and a beat-numbered script.
  - **`script-to-prose`** turns that script and bible into narrative prose,
    keeping every event and line of dialogue the script specifies.

  They work on their own, without a voice profile. Run the voice gate over
  the prose they produce, the same as any draft.

What it deliberately doesn't do: ship a draft without your edit, generate
from anything not grounded in your own voice profile, or claim to
automatically fact-check anything. See `docs/AUTHORING-STRATEGY.md` for why.

## Requirements

- An agent to run it: [Claude Code](https://claude.com/claude-code) (included
  with paid Claude plans) or [Codex](https://openai.com/codex/) (included with
  paid ChatGPT plans). Both have desktop apps, so you don't need a terminal
  once the repo is set up.
- git
- Python 3 (stdlib only — `tools/voice-gate.py` has zero third-party
  dependencies)

## Setup

1. Clone this repo (or use it as a template for a new one).
2. Copy the example config into place:
   ```sh
   cp -r config.example config
   ```
3. Enable the pre-commit voice gate (optional but recommended):
   ```sh
   git config core.hooksPath tools/hooks
   ```

From here, either try the quickstart below first (recommended — it's a five
minute walkthrough using bundled fabricated material), or skip straight to
"Using this for a new project."

## Quickstart (using the bundled example)

The repo ships with `config.example/sample-source/` — three short, fully
fabricated posts — so you can run the whole loop before touching your own
material:

```sh
cp -r config.example config
```

Then, in Claude Code or Codex (see "Claude Code or Codex" below for how to
start each step):

1. `/bootstrap-voice` — point it at `config/sample-source/`. It'll produce a
   voice profile under `voice/` from the example posts.
2. `/draft` — generate a new short-form piece grounded in that profile.
3. `tools/voice-gate.sh drafts/<file>.md` — check it by hand, or let the
   pre-commit hook do it for you.
4. Edit the draft as if it were real. Then run `/learn` to see how the
   diff-capture loop works.

Once you're comfortable with the shape of it, move on to the real thing
below.

## Using this for a new project

This is the full loop, start to finish, for a real project rather than the
bundled example. It assumes you've done the one-time Setup steps above.

1. **Feed it your own writing.** (Writing a book with no manuscript yet?
   Start with `/interview` instead: it builds the book's Stage 1 material
   from conversation, and its interview notes can seed a provisional voice
   profile if you have little written work to point step 2 at.) Two ways in: point `/ingest` at a folder or
   a git repo of your existing material (a blog archive, old essays, past
   work — whatever you have), which sorts it into a categorized, deduped
   intake queue under `sources/processed/`; or skip straight to step 2 and
   hand `/bootstrap-voice` a folder directly if you don't need the sorting
   step. Define your own categories in `config/categories.json` first if
   you're using `/ingest` — there's no default list, since a generic tool
   can't guess your subject matter.
2. **Run `/bootstrap-voice`.** Point it at your own material (either the
   folder you fed `/ingest`, or `sources/processed/` if you used it). This
   is a guided analysis, done in conversation with your agent, that separates
   your writing into "authentic" and "uncertain/AI-assisted" buckets, then
   produces `voice/profile/`, `voice/purest/` (exemplars), `voice/eval-only/`
   (anti-examples, never generation sources), and a starter `config/VOICE.md`.
3. **Draft.** Run `/draft` — short-form for a single piece (angle → draft →
   gate → one review pass → output), or long-form for anything with real
   internal structure, like a chapter (bottom-up through `01-raw-statements.md`
   → `02-clusters.md` → `03-skeleton.md` → `04-draft.md`). Every generated
   passage is grounded in the voice profile from step 2 and gated
   automatically before you see it.
4. **Edit it.** The output is a scaffold, not a final — edit it the way you
   normally would. `/draft` keeps a frozen, unedited copy alongside it
   specifically so the next step has a baseline to diff against.
5. **Run `/learn`.** After you've edited a batch, this diffs each one
   against its frozen original, infers what the edit reveals, and appends
   entries to `config/VOICE-LEDGER.md` — so the next `/draft` starts closer
   to your actual voice. A repeatable, mechanical edit (a word or phrase you
   keep cutting) gets proposed as a new rule for
   `config/voice-rules.local.json` instead of relying on you to catch it by
   hand every time.

Steps 3-5 repeat indefinitely as your ongoing writing loop. Revisit step 2
occasionally as your voice profile needs sharpening — it's a starting point,
not a one-shot oracle.

## Setting up without a terminal

`docs/SETUP-GUIDE.md` is a plain-language guide for non-technical authors: everything in the browser with ChatGPT (Codex) or Claude (Claude Code), nothing to install.

## Engine updates

Copies made from this template get a weekly "Engine update" pull request when the engine changes. It leaves your own material alone (see `.github/.templatesyncignore`). It needs one setting in your copy: **Settings > Actions > General**, then tick **Allow GitHub Actions to create and approve pull requests**.

## Claude Code or Codex

The engine runs the same way in either. The skills, the voice gate, and the
hooks are shared; only how you start a step differs.

| | Claude Code | Codex |
|---|---|---|
| Orientation file it reads | `CLAUDE.md` (imports `AGENTS.md`) | `AGENTS.md` |
| Where it finds the skills | `.claude/skills/` | `.agents/skills/` (symlinks) |
| Start a step | `/draft` | `$draft`, or pick it from `/skills` |

This README writes steps as `/draft`, `/learn`, and so on. In Codex, read
those as `$draft`, `$learn`.

The five pipeline skills only run when you ask for them, in both tools, so an
agent won't start a drafting run on its own. You can also just say what you
want ("let's draft the next chapter") and the agent will pick the right
skill.

**Editing or adding skills.** Edit the copy in `.claude/skills/`. After adding,
renaming, or removing one, run `tools/link-agent-skills.sh` to refresh the
links in `.agents/skills/`. CI checks they match. On Windows, git checks
symlinks out as plain files unless symlinks are enabled; if you can't enable
them, run `tools/link-agent-skills.sh --copy` instead.

**If you don't use git yourself.** Ask your agent to commit for you at
natural stopping points. It runs the voice gate first, the same as the
pre-commit hook would.

## Project layout

```
tools/                  the deterministic gate + starter rules + hooks
.claude/skills/          the five protocol skills and three fiction skills (the copy you edit)
.agents/skills/          symlinks to .claude/skills/, so Codex finds the same skills
AGENTS.md, CLAUDE.md     shared agent orientation; CLAUDE.md just imports AGENTS.md
docs/                    AUTHORING-STRATEGY.md, voice-ledger-format.md, CHAT-INTERVIEW.md
config.example/          placeholder rules + fabricated sample posts
voice/                   built by /bootstrap-voice (not checked in until you run it)
drafts/, config/VOICE-LEDGER.md built by /draft and /learn as you use the pipeline
book/, chapters/         built by /interview (brief, chapter map, Stage 1 files) and /draft long-form
```

## Design philosophy

Voice is judgment, so everything upstream of the deterministic gate — the
analysis in `/bootstrap-voice`, the drafting in `/draft`, the diff-reading in
`/learn` — is a guided protocol for an agent session to work through
with you, not a script trying to automate judgment away. Only the mechanical,
genuinely rule-based parts (the gate itself, hooks, CI) are code. See
`docs/AUTHORING-STRATEGY.md` for the full reasoning, including what this
engine deliberately does not try to do.
