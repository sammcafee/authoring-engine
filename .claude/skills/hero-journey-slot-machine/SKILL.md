---
name: "hero-journey-slot-machine"
description: "Use when the user wants to randomly generate a story premise by spinning Hero's Journey reels (hero, guide, shadow, boon, moral, etc.), then hand the result to story-interview-to-script."
---

# Hero's Journey Slot Machine

Spin a set of reels built on Joseph Campbell's monomyth, read the combination for the story it implies, let the user hold and re-spin until a combination catches, then write a `story-seed.md` that feeds the `story-interview-to-script` skill (which in turn feeds `script-to-prose`).

Pipeline: **slot machine -> story-seed.md -> story-interview-to-script -> story-bible.md + script.md -> script-to-prose -> prose**

The user is the author. The machine supplies collisions; the user decides what is kept. The value is in the friction between reels that would never be paired on purpose, so do not smooth a strange combination into a safe one.

## 1. Commands the user can give

- **Spin** (default: full spin, all 15 core reels).
- **Quick spin**: 7 reels only (Hero, Setting, Guide, Shadow, Boon Form, Boon Nature, Moral).
- **Spin with twist**: full spin plus the Twist reel.
- **Hold X, Y**: keep those reels, re-spin everything else.
- **Re-spin X**: re-spin only that reel.
- **Nudge X**: move that reel one position up or down (user's choice; default down), the way a real machine's nudge works.
- **Three machines**: run three independent spins side by side, with a one-line reading each, so the user can pick one.
- **Set X to ...**: the user overrides a reel with their own entry. Their entry is theirs; mark it `(chosen)`.
- **Lock it in**: accept the current combination and move to the seed (section 5).

Accept these loosely; the user may phrase them however they like.

## 2. How to roll (use real randomness)

Do not "pick randomly" in your head; language models favor the same entries. Roll with code:

```bash
python3 -c "import secrets; print([(secrets.randbelow(12)+1, secrets.randbelow(20)+1) for _ in range(16)])"
```

Each pair is (position 1-12, wild roll 1-20) for reels in the order of section 3. Use as many pairs as reels being spun; ignore the rest.

- Position selects the entry on that reel.
- **Wild roll of 1** (about 1 in 20): that reel lands on **WILD**. Invent a fresh entry for that reel that is specific, concrete, and not a stock fantasy cliche, and label it `WILD`. Ignore the position number.
- If no shell is available, ask the user for a string of numbers or roll in whatever code tool exists. Never fake it.

## 3. The reels

Each reel has 12 positions. Campbell's stage is in parentheses so the seed maps cleanly to the journey.

### Reel 1: Hero (the one who goes)
1. A night-shift nurse who has stopped feeling anything at deaths
2. The youngest of seven, never expected to inherit anything
3. A disgraced oracle whose last prophecy was wrong
4. A widowed farmer whose soil has gone dead
5. A child who can hear what animals are afraid of
6. An executive the morning after being quietly pushed out
7. A ferryman's apprentice who has never crossed the river
8. A retired soldier who now keeps bees
9. A novice monk who cannot stop laughing during meditation
10. A mapmaker who has never left the city
11. A horse trainer who trusts animals more than people
12. A thief who steals only memories

### Reel 2: Wound (what is missing in the ordinary world)
1. A grief that was never mourned
2. A gift abandoned to please a parent
3. A promise broken to a dying friend
4. A body that no longer feels like home
5. Success that tastes like ash
6. Exile from a community over a single mistake
7. A name taken away
8. Terror of being truly seen
9. A land that has stopped giving
10. A love chosen safely instead of truly
11. An inherited debt, literal or spiritual
12. Certainty that there is nothing more

### Reel 3: Setting
1. A drowned city where bells ring at low tide
2. A high-desert monastery at the edge of a salt flat
3. A northern lake in the week the ice breaks up
4. A corporate campus whose lights never go off
5. A forest where the trees are older than language
6. A border town that keeps two calendars
7. A field hospital at the edge of a war
8. A farm in its third year of drought
9. An underworld beneath a subway system
10. A floating market on a monsoon river
11. A ship crossing an ocean that keeps getting wider
12. A mountain village in the one week the pass is open

### Reel 4: Call (Call to Adventure)
1. A stranger dies and leaves them a key
2. An animal refuses to leave their door
3. The same dream three nights running
4. A letter arrives forty years late
5. The well goes dry
6. A child goes missing in the woods
7. They are accused of something they did not do
8. Someone they love falls suddenly ill
9. The voice of the dead in radio static
10. A festival mask that will not come off
11. They are offered exactly what they always wanted, at a price
12. Their own map shows a place that is not there

### Reel 5: Refusal (Refusal of the Call)
1. Too busy; there is always one more thing first
2. Someone depends on them
3. They tried once before and failed
4. They do not believe they are the one
5. Pride: they do not take help or orders
6. Fear dressed as prudence
7. A vow made long ago
8. They say yes too fast, which is its own refusal
9. They send someone else in their place
10. They are sick, or think they are
11. Their community forbids it
12. No refusal at all; they go gladly, and that is the problem

### Reel 6: Guide (Meeting the Mentor)
1. A horse that will not be ridden, only followed
2. An old woman who answers questions with questions
3. A rival from childhood
4. A dead teacher who appears in reflections
5. A child who is unaccountably wise
6. A drunk who was once a priest
7. A crow, and later many crows
8. The hero's own future self, tired and kind
9. A book that rewrites itself each night
10. A healer who demands an odd payment before every lesson
11. A gardener who will only talk about soil
12. No one: the hero must learn to hear their own body

### Reel 7: Talisman (Supernatural Aid)
1. A thread that pulls toward the truth
2. A drum that slows the heart
3. A coin that can be spent only once
4. A song half-remembered from infancy
5. A bowl that is always half full
6. A broken compass that points to what you fear
7. Seeds that grow overnight in the right soil
8. A borrowed name that opens doors
9. A mirror that shows your face before you were born
10. A bridle woven from a horse's tail
11. A candle that burns only while you tell the truth
12. A breath practice taught in a single sentence

### Reel 8: Threshold Guardian (Crossing the First Threshold)
1. A customs officer who demands a declaration of every regret
2. A flooded river with no ferry
3. The hero's own mother, standing in the door
4. A riddler who is mostly bored
5. A wall of fire that is cold to the touch
6. A bureaucracy that requires a form no one has
7. A dog with three different moods
8. A gatekeeper who lets everyone through, but only once
9. A toll payable in a memory
10. A fog that erases names
11. A twin who insists the hero is the impostor
12. Silence: anyone who speaks is turned back

### Reel 9: Shadow (the ogre, the witch, the villain)
1. An ogre who eats grief, and is starving
2. A witch who offers to take away all pain
3. A king who cannot die and wishes he could
4. A smiling optimizer who turns every living thing into a metric
5. The hungry ghost of an ancestor
6. A drought that has a voice
7. A beloved leader whose love requires obedience
8. The version of the hero who never left home
9. A trickster who has forgotten it was supposed to be a game
10. A sorcerer collecting true names
11. A crowd, kind one by one, cruel together
12. A devouring mother who keeps her children young forever

### Reel 10: Temptation (Woman as Temptress, read broadly: the seduction that would end the journey)
1. Rest, offered sincerely
2. Being right
3. Being chosen
4. A perfect home that asks you to stay
5. Revenge, presented as justice
6. Mastery that requires never leaving the study
7. Forgetting
8. A lover who loves who you used to be
9. Wealth enough to fix everything except the real problem
10. The guide's approval
11. Certainty
12. Martyrdom

### Reel 11: Ordeal (Belly of the Whale / the Abyss)
1. Swallowed by the earth for three days
2. Sits with the shadow through one long night without speaking
3. Loses the talisman and goes on anyway
4. Must ask the shadow for help
5. Dies, briefly, and is returned
6. Must give away the thing they came for
7. Drowns, and finds they can breathe
8. Must forgive the unforgivable
9. Lost in a labyrinth of their own past choices
10. Must leave the guide behind, or bury them
11. Must let a stranger make the decision
12. Must be seen fully by the person they fear most

### Reel 12: Boon Form (the shape of the Ultimate Boon)
1. A seed
2. A word
3. A song
4. A wound that heals others
5. Water
6. A child
7. A map of nowhere
8. Permission
9. Fire
10. A new name
11. Stillness
12. A question instead of an answer

### Reel 13: Boon Nature (what the boon actually does)
1. Restores a dead land
2. Lets the dead rest
3. Ends a cycle of inherited violence
4. Gives a community the ability to grieve
5. Returns what was stolen
6. Lets people see each other truly
7. Breaks a spell of busyness
8. Reconnects people to animals
9. Ends the hero's need to be a hero
10. Opens a door that can never be closed again, for good and ill
11. Teaches one thing that cannot be unlearned
12. Is useless until it is given away

### Reel 14: Return (Refusal of the Return, Magic Flight, Rescue from Without, Master of Two Worlds)
1. Refuses to return
2. Magic flight, pursued by the shadow
3. Rescued from without by someone unlikely
4. Returns, and no one believes them
5. Returns as master of two worlds
6. Returns and the boon fails; the journey was the boon
7. Returns in secret and changes things quietly
8. Returns to a home changed past recognition
9. Sends the boon home and stays behind
10. Returns, and must now become the guide
11. Returns too late, but not for everyone
12. Returns and must defend the boon from home itself

### Reel 15: Moral (the truth the story carries)
1. What you resist persists
2. The gift is in the wound
3. You cannot be given what you refuse to receive
4. Home is a practice, not a place
5. Power shared is power multiplied
6. The enemy is a teacher in disguise
7. Grief is love with nowhere to go
8. Letting go is not losing
9. The land remembers
10. No one is saved alone
11. Attention is the rarest form of love
12. The self you are protecting is not the self you are

### Reel 16: Twist (only on "spin with twist")
1. The guide and the shadow are the same being
2. The hero is someone else's shadow
3. The story is told by the talisman
4. The ordeal comes first; we learn the call last
5. The boon is in the hero's pocket from the first page
6. Giving in to the temptation is the right choice
7. There are two heroes and only one returns
8. The setting is alive and is on its own journey
9. The moral is spoken by the villain
10. The threshold guardian is the hero's child
11. The hero refuses the call for good; the story is what happens instead
12. No twist: play it straight

Mode and tone are not a reel. The interview skill asks for tone, and the reading (section 4) may suggest one.

## 4. Showing a spin

The user is often on a phone. Keep it compact.

**The reels**: one line per reel, `Reel: result (#position)`, with `WILD`, `(held)`, or `(chosen)` where they apply.

**The reading**: treat the combination like a tarot spread, not a checklist. In one short paragraph, say the story this combination implies: who the hero is, what they are missing, and how the shadow, the ordeal, and the boon answer that wound. Find the coherence in the strange pairing rather than explaining it away.

**Where it grinds**: 2 or 3 bullets naming the tensions between reels. This is where the story lives (for example: "the boon is permission, but the shadow is a leader whose love requires obedience; who is allowed to grant it?").

**Echoes** (one line, optional): a myth, tradition, or psychological frame the combination resonates with (Campbell, Jung, the Vedas, Zen, shamanic journeying, the Aramaic Jesus sayings, and so on). A pointer, not a lecture.

Then one line offering the moves: hold, re-spin, nudge, or lock it in.

Do not editorialize about whether a combination is "good." If the user dislikes a reel, they will re-spin it.

## 5. Lock it in: writing story-seed.md

When the user locks a combination, write `story-seed.md` in this format and send it to them as a file. Every reel result the user kept is their choice. The reading and the grind points are proposals: mark them `[PROPOSED]` so the interview confirms them rather than treating them as decided.

```
# Story Seed: <working title, proposed>

## Spin
- Hero: <result>
- Wound: <result>
- Setting: <result>
- Call: <result>
- Refusal: <result>
- Guide: <result>
- Talisman: <result>
- Threshold Guardian: <result>
- Shadow: <result>
- Temptation: <result>
- Ordeal: <result>
- Boon Form: <result>
- Boon Nature: <result>
- Return: <result>
- Moral: <result>
- Twist: <result or none>

## Reading [PROPOSED]
<the paragraph from section 4>

## Tensions to explore [PROPOSED]
- 

## Mapping to the interview
(Pre-answers for story-interview-to-script. Confirm, don't re-ask.)

### Frame
- Source: invented
- One-sentence story [PROPOSED]:

### Characters (sketches only; the interview fills full sheets)
- Hero: <who> | Wants: <answer to the wound> | Fears: <from refusal>
- Guide: <who>
- Shadow: <who> | Wants: <what the shadow is hungry for>
- Threshold Guardian: <who or what>

### Setting
- Period and place: <from reel>

### Themes and motifs
- Moral: <result>
- Recurring object: <talisman>, and later <boon form>

### Spine (maps to interview Phase 4)
- How it starts / what's normal: <hero> living with <wound> in <setting>
- What changes: <call>, first met with <refusal>
- Crossing: <guide> and <talisman>; <threshold guardian>
- Worst moment: <temptation>, then <ordeal>
- How it ends: <boon form> that <boon nature>; <return>
- What's different afterward [PROPOSED]:
```

## 6. Handoff

After delivering the seed, tell the user in one or two sentences that it is ready for `story-interview-to-script`, and offer to start the interview now. If they say yes, load that skill and run it with the seed as the user's opening account: confirm the seed's answers at each phase reflection, ask only about the gaps, and carry `[PROPOSED]` items as proposals until the user accepts or rewrites them.

## 7. Changing the reels

If the user wants to add, remove, or rewrite reel entries permanently, propose an edit to this skill with the change. Within a session, "Set X to ..." covers one-off overrides.