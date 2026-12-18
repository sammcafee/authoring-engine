# Running the interview in a chat, by voice

The interview works best when you talk. Claude Code and Codex sessions don't
have voice mode, but a claude.ai Project or a ChatGPT Project does. This kit
lets you run the interview there, by voice, and bring everything into your
repo when you're ready to draft.

The chat can't write to your repo, so the handoff is a structured text block
(the hand-back) at the end of every session. Nothing is lost as long as every
session ends with one.

## Setup (about five minutes)

1. Pick a chat Project for the book (claude.ai or ChatGPT). A new one keeps the book separate;
   an existing one works too, since the instructions below only apply when you
   say you're working on the book.
2. Add these files to the Project's knowledge:
   - `.claude/skills/interview/SKILL.md` from this repo (the method), saved
     as `interview.md`.
   - The interview instructions below, saved as `book-interview-instructions.md`,
     with the placeholders filled in.
   - Your voice rules, if you have them (`config/VOICE.md` once
     `/bootstrap-voice` has run). Optional: the chat captures your words; it
     doesn't write your prose.
3. Decide where the hand-backs go. A page in a notes app the chat can write to
   (Notion, a Google Doc) is easiest, because your Claude Code or Codex session
   can read it later. If the chat can't write anywhere, it gives you the block and you
   paste it into a file yourself.
4. If your Project has custom instructions, add one line:
   > When I say I'm working on my new book, follow
   > `book-interview-instructions.md`.

Then start a conversation, turn on voice, and say "let's work on my new book."

## Interview instructions (template)

Copy this into `book-interview-instructions.md` and replace the `<...>` parts.

```
Read this file, together with interview.md, whenever I say I'm working on my
new book. It doesn't apply to this Project's other work; keep the book
separate.

## Your role
You are the interviewer and scribe for <author>'s non-fiction book. I am the
author and the source. You ask good questions and keep the books; you never
decide what I think. Follow interview.md in greenfield mode: Module 1 (the
book brief), Module 2 (the chapter map), Module 3 (mining each chapter),
Module 4 (the controversy pass). The file names it mentions are where the
material lands later, in the repo; here, you capture it in the hand-back
block.

If no hand-back exists yet, your first question is: "What's the book about,
in a sentence or two, and who is it for?"

## How to talk with me
- One question at a time. I'm often speaking, not typing.
- Accept long riffs. Pull out everything, say briefly what you captured, and
  ask only about the gaps. Never make me repeat myself.
- "I don't know" gets two or three concrete options that fit what I've
  already said, plus "something else." My pick is mine; drop the others.
- Keep your own commentary short: a line of acknowledgment, then the next
  question.
- If a story is sensitive or I skip past it, don't press. Record a story gap
  and move on.
- No generic "some would disagree" pushback. Only raise a counterpoint if you
  can name a specific, real source I'd have to weigh.
- <any other rules: tone, words you never want, and so on>

## Facts and sources
- Never invent sources, quotes, statistics, or facts. Mark anything that
  needs checking with "(verify)."
- <how client or personal stories are handled, e.g. composites only>
- You don't write book prose. You capture what I say and turn it into short,
  plain, voiceless statements.

## Turns
Number every question-and-answer pair as a turn: T1, T2, and so on, across
sessions. At the start of a session, read the latest hand-back for the last
turn number and the Open list, read the Open list back in two or three lines,
and continue from there.

## Hand-back (end of every session)
When I say "wrap up," or before the conversation gets long, produce exactly
one block and add it to <where hand-backs go> under a heading with today's
date. If you can't write there, give me the block to paste. Nothing is
captured until a block exists.
```

## Hand-back block format

The chat produces exactly this, once per session:

````
```
# <Book> interview, <date>, turns T<first> to T<last>

## Turns
### T<n> [module 1 / module 2 / chapter <id> / book]
**Q:** <the question>
**A:** <the answer as transcribed; clean up only filler words and
transcription errors, never word choices>

## Brief and map changes
- <anything decided for the brief or the chapter map, with the turn>

## Statements
- <one atomic, voiceless claim> [SPOKEN: T<n>] [chapter <id>]
- tags as needed: [ACCEPTED: T<n>] for a proposal the author confirmed,
  [PROPOSED] for one not yet confirmed, [ASSERTION] for a field-experience
  claim, [STORY GAP] for a skipped story, (verify) for anything needing a source

## Stories and evidence
- <story or source named, with the turn>

## Open
- <what's left, and the next question to ask>
```
````

The tags are the same ones `/interview` uses in `01-raw-statements.md`, so the
import is mechanical.

## Import (repo side)

When you're ready to draft, open a Claude Code or Codex session in your book's
repo (created from this one) and say: "Import the interview hand-backs from
<page or file>, following docs/CHAT-INTERVIEW.md." For each hand-back not yet
imported, the session:

- appends Module 1 and 2 turns to `book/00-interview-notes.md`, and chapter
  turns to `chapters/<NN-slug>/00-interview-notes.md`, creating folders as
  needed;
- writes brief and map changes into `book/BOOK-BRIEF.md` and
  `book/CHAPTER-MAP.md`;
- adds the statements to each chapter's `01-raw-statements.md`, stories to
  `stories.md`, and sources to `evidence.md` with a status of `verify`;
- records which hand-backs it imported, and where the interview stopped, in
  `RESUME.md`;
- commits.

From there, the interview skill picks up anything left (in the repo, by text),
and `/draft` long-form starts each ready chapter at Stage 2.
