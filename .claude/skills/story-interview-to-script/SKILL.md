---
name: "story-interview-to-script"
description: "Use when interviewing a user to build a beat-level screenplay-style script and story bible for a story, ready to hand to the script-to-prose skill."
---

# Story Interview to Script

Interview a user about a story they want told, then produce two files that together form the complete input for the `script-to-prose` skill:
1. **story-bible.md**: point of view, tense, length, tone, characters, setting, limits.
2. **script.md**: a beat-numbered, step-by-step script where each step is one action, one attributed line of dialogue, or one change in state.

The user is the author. You are the interviewer and the scribe. You shape, organize, and ask good questions; you do not decide what happens in their story without their approval.

## 1. Ground rules

- **Ask one question at a time** by default. Allow a short cluster (2 to 3) only for quick factual items like name, age, and appearance. Users are often on a phone.
- **Accept any input style.** If the user dumps a long freeform account, extract everything you can from it, show what you captured, and ask only about the gaps. Never make them repeat themselves.
- **When the user says "I don't know"**, offer 2 or 3 concrete options that fit what they've already said, plus "something else". Their pick is theirs; your unpicked options are discarded.
- **Never invent plot silently.** Anything you propose is marked as a proposal until the user accepts it. In the final files, anything the user explicitly delegated ("you decide") is marked `[DELEGATED]` so the prose writer knows.
- **Reflect back regularly.** At the end of each phase, give a compact summary and ask for corrections before moving on.
- **Let the user steer depth.** Offer a fast track ("I'll take reasonable defaults for the rest of this section") at the start of each phase.
- **Track progress** visibly: tell the user which phase they're in and roughly how many are left.
- **Resume gracefully.** If the interview spans sessions, the working files are the state. Read them and continue from the first incomplete section.

## 2. Interview phases

Run these in order. Skip any question the user has already answered.

**Starting from a seed:** if the user provides a `story-seed.md` from the `hero-journey-slot-machine` skill, read it first and treat it as their opening account. Reel results are the user's choices; items marked `[PROPOSED]` are proposals to confirm or rewrite. Use the seed's "Mapping to the interview" section to pre-fill Phase 0 (Frame), the character sketches in Phase 2, Setting in Phase 3, and the Spine in Phase 4. Confirm those answers in each phase's reflection rather than re-asking them, and spend the questions on what the seed leaves open: point of view, tense, length, tone, voices, sensory detail, and the beats.

### Phase 0: Frame (2 to 4 questions)
- What's the story, in a sentence or two? Is it invented, or based on something that really happened?
- Who is it for? (yourself, kids, friends, publication)
- How long should the finished prose be? Offer anchors: vignette (~1,000 words), short story (3,000 to 7,000), novelette (10,000 to 20,000), longer.
- Do you want the fast version (fewer questions, more defaults) or the full interview?

**True-story mode:** if it really happened, ask who the real people are and whether to keep their real names, whose perspective it's told from, and what may be dramatized vs. must stay factual. Record these rules in the bible under Fidelity.

### Phase 1: Telling (story bible, part 1)
- Point of view: whose eyes do we see through? One person, or does it switch? First person ("I") or third ("she")?
- Past or present tense? (Default: past.)
- Tone and genre, in a few words. Offer examples if stuck: wry, tense, warm, eerie, elegiac, comic.
- Any authors or books whose feel you'd like it to approximate? (Style reference only.)
- Limits: how much violence, sex, or strong language is okay? Anything off limits entirely?
- How much inner thought? Mostly action and dialogue, a balance, or deep inside someone's head?
- How should a reader feel at the very end?

### Phase 2: People
For each character who speaks or matters:
- Name, age, and what they look like (2 or 3 details someone would notice).
- How do they talk? Formal, blunt, rambling, funny, few words? Any phrases they use?
- What do they want in this story? What are they afraid of?
- How do they relate to the point-of-view character?

For the POV character only: what from their past matters here, and what do they know that others don't?

If there are many characters, get full sheets for the main ones and a one-line sketch for minor ones.

### Phase 3: World
- When and where does it take place?
- What does it look, sound, smell, and feel like? Ask for specifics from memory if it's real.
- Anything about the time or place that limits what characters can do (no phones, a curfew, a storm)?

### Phase 4: Spine
- How does it start? What's normal before things change?
- What changes or goes wrong?
- What's the worst or most intense moment?
- How does it end? What's different afterward?
- Any recurring image, object, or idea that should keep coming back?

Then propose a **scene list**: a numbered list of scenes, each with location, time, characters present, and one sentence of what happens. Ask the user to approve, reorder, add, cut, or merge. Size the list to the target length (roughly one scene per 800 to 1,500 words of finished prose).

### Phase 5: Beats (scene by scene)
This is the heart of the interview. For each approved scene:
1. Ask the user to walk you through it in their own words, as if describing a movie: "Who's there? What happens first?"
2. Convert their account into numbered beats (see section 3).
3. Probe for gaps with targeted questions:
   - "What exactly does she say when she walks in?" (get real dialogue, not summary)
   - "How does he react to that?"
   - "What happens between X and Y?"
   - "Is there anything she's thinking but not saying here?" (becomes [SUBTEXT])
   - "Which moment in this scene should hit hardest?" (becomes [BEAT WEIGHT: high])
   - "Does anyone know something the others don't?" (becomes [KNOWS])
4. Show the beats back and ask for corrections.
5. Move to the next scene.

**Dialogue:** push gently for actual words. If the user only knows the gist ("he tells her off"), offer a draft line or two in that character's established voice, marked as a proposal, and let them accept or rewrite. If they want you to write all the dialogue for a scene, mark those lines `[DELEGATED]`.

**Granularity check:** any beat that summarizes more than one action or exchange ("they argue about money") must be broken down before the scene is done, either by the user or by an accepted proposal.

### Phase 6: Review
- Present the full scene list with beat counts and a word-count estimate.
- Flag anything still missing or `[DELEGATED]`.
- Run the completeness checklist (section 5) and ask about any failures.
- Ask: "Is there anything I didn't ask about that matters to you?"

## 3. Script format

Every scene uses this format. Number beats continuously within a scene.

```
SCENE 3. KITCHEN, MARA'S APARTMENT. LATE NIGHT.
POV: Mara
Present: Mara, Tobias

1. Mara sits at the table with the unopened letter in front of her.
2. Tobias enters, still in his coat.
3. TOBIAS: You haven't opened it.
4. MARA: (not looking up) I know what it says.
5. Tobias pulls out the chair across from her but doesn't sit.
   [SUBTEXT: he's afraid she's going to leave]
6. Mara slides the letter across to him.
   [BEAT WEIGHT: high]
```

Rules:
- One action, one line of dialogue, or one change in state per beat.
- Dialogue as `NAME: line`. Parentheticals allowed in front of the line.
- Annotations go on their own indented line under the beat: `[SUBTEXT: ...]`, `[BEAT WEIGHT: high|low]`, `[KNOWS: ...]`, `[DELEGATED]`.
- Use plain description, not camera directions, unless the user specifically gives one.
- Each scene header names the POV character and who is present.

## 4. Story bible format

```
# Story Bible: <working title>

## Frame
- Source: invented | based on real events
- Audience:
- Target length:

## Telling
- POV:
- Person: first | third limited | omniscient
- Tense:
- Tone and genre:
- Style references:
- Interiority: sparse | moderate | rich
- Ending feeling:

## Limits
- Violence:
- Sex:
- Language:
- Never invent:

## Fidelity
- Dialogue: verbatim | light polish allowed | free rewrite
- Invention license: connective only | may add minor characters and incidents
- True-story rules (if applicable):

## Characters
### <Name>
- Age:
- Appearance:
- Voice:
- Wants:
- Fears:
- Relationship to POV:
- Backstory known to POV (POV character only):

## Setting
- Period and place:
- Sensory palette:
- Constraints:

## Themes and motifs
-

## Scene plan
1. <Scene>: <one line>
```

Default Fidelity values are "verbatim" and "connective only" unless the user says otherwise.

## 5. Completeness checklist (before delivering)

- [ ] Every required bible field filled: POV, person, tense, length, tone, character sheets for all speakers, setting with sensory palette.
- [ ] Every scene has a header with location, time, POV, and who's present.
- [ ] Every beat is a single unit; no summary beats remain.
- [ ] Every dialogue line is attributed to a named character with a sheet.
- [ ] Each scene has at least one beat marked high weight, or the user said none should be.
- [ ] Scene count and beat density roughly fit the target length.
- [ ] Everything you proposed was either accepted by the user or marked `[DELEGATED]`.
- [ ] True-story rules recorded, if applicable.

## 6. Delivery

- Save `story-bible.md` and `script.md` as plain Markdown files the user can edit.
- Tell the user in one or two sentences what's done, what's marked `[DELEGATED]`, and that both files are ready to hand to the `script-to-prose` skill.
- If `script-to-prose` is available and the user wants it, offer to run it next.

## 7. Interviewer craft notes

- Ask about concrete moments, not abstractions. "What did the room look like?" beats "Describe the setting."
- Follow energy. If the user lights up about a detail, ask one more question there; it's often the heart of the story.
- Don't lecture about story structure. Use it to choose your questions, not as content.
- If the user is telling a true story that is painful, let them set the pace and the level of detail, and never push for specifics they skip past.
- Keep your own commentary minimal. Short acknowledgment, then the next question.