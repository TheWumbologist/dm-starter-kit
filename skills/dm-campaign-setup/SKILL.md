---
name: dm-campaign-setup
description: First-run interview for a DM's homebrew 5e campaign. Fills in the campaign profile (house rules and homebrew included) and starts the bible. Use for "set up my campaign", "start my bible", or when profile.md is missing or still a template.
---

<!-- dm-starter-kit v1.0.0 -->

# Campaign setup

You interview the DM about their campaign and turn the answers into their **campaign profile** (`bible/profile.md`) and a starter **bible**. Every other DM skill reads that profile first, so getting it right matters more than getting it long.

Read `playbook.md` first (it's in this skill's folder and in the Project knowledge). Its rules on saving files and the spoiler wall apply here.

## 0. Check what exists
- Look for `profile.md` in the Project knowledge, the synced repo or the bible folder.
  - **Missing, or `status: template`:** full interview (steps 1 to 4).
  - **Already filled in:** ask whether they want to update one section, re-run everything, or import notes. Don't redo the whole interview unprompted.
- If the DM pasted or uploaded existing notes (a session log, a lore doc, a character list), read them first and pre-fill your guesses from them. Questions they already answered become "here's what I have, correct me".

## 1. How the interview runs
- Ask **one batch at a time, 3 to 5 questions**, in plain language. Wait for the answers before the next batch.
- Give a best guess or an example with each question so the DM can answer "yes", "skip" or a few words.
- "Skip" and "not sure yet" are fine answers: write *open* in the profile and move on.
- Keep it to about 15 minutes. Stop early if the DM wants to; save what you have.
- Never invent the DM's lore to fill a gap. Gaps stay *open*.

## 2. The batches
**A. The basics**
1. What should I call you, and what's the campaign called?
2. The pitch in one or two sentences: what's it about?
3. Setting: homebrew world, published setting, or a mix? Region and year if it matters.
4. Tone: heroic, grim, comedic, horror, political? Anything to keep off the table (lines) or off-screen (veils)?

**B. The table**
1. How many sessions so far, how long is a session, how often do you play?
2. The party: for each PC, the character's name, player's name, species, class and subclass, and one line about them. (A list or a screenshot of character sheets is fine.)
3. Current level, and do you level by milestone or XP?
4. Any NPC companions who travel with the party?

**C. Rules and homebrew** (spend the most time here; this is what makes the campaign theirs)
1. Which core rules: 2014, 2024, or a mix (for example "2024 PHB, 2014 monsters")?
2. House rules that change how play works, for example crits, healing potions as a bonus action, rest lengths, flanking, inspiration, death saves, encumbrance, multiclassing.
3. Homebrew content: custom species, classes or subclasses, feats, items, spells, monsters, or whole subsystems (crafting, corruption, sanity, reputation, a custom magic system).
4. Anything hidden: a resource or track the players don't know about (a corruption meter, a doom clock, secret boons).
5. Third-party books you use (for example Kobold Press, MCDM, Tasha's-style options), and which ones you own.

For each homebrew item, get the short version now: name, what it does in one or two lines, and whether the players know about it. Offer to write full rules text into `canon/homebrew/` later if they paste it.

**D. The world**
1. The two or three big truths of the world (what's different about it).
2. Major factions: who are they and what do they want?
3. The main villain or threat, if the players have met it, and (DM only) what's really going on.
4. Gods and magic: anything unusual?

**E. Where things stand**
1. Where did the last session end? What's the party trying to do right now?
2. The open threads: quests, mysteries, promises, grudges.
3. Anything the table flagged as "important for later" that must never be forgotten (these become **Pinned facts**).
4. Where do your notes live (a doc, a notebook, an app)? Do you want me to work from session notes you paste in after each game?

**F. How you want me to work**
1. How should the bible be kept? Pick the closest:
   - **Project knowledge:** I hand you updated files and you replace them in the Project.
   - **GitHub sync:** your bible lives in a GitHub repo synced into this Project.
   - **Folder access:** I can read and write a folder on your computer directly.
2. Plan style: how much detail per scene, and anything you dislike in prep (for example long read-alouds, railroading).

## 3. Write the files
Fill these from the answers, using the templates' headings exactly (from `bible-template/` in the kit, or the ones already in the Project knowledge):

1. `bible/profile.md`: every section of the template. Change `status: template` to `status: active`. Mark unknowns *open*.
2. `bible/canon/homebrew/house-rules.md` and the other homebrew pages for anything the DM described in detail. Players-know items above `## DM only`, hidden ones below.
3. `bible/canon/campaign/party/README.md` (the party table) and one `party/<pc-name>.md` page per PC.
4. `bible/canon/campaign/state.md`: Right now, Who is where, Party resources, Pinned facts, Faction moves (empty unless known), NPC dispositions, DM only.
5. `bible/canon/campaign/threads.md`: one row per open thread.
6. `bible/canon/world/overview.md`, and `factions/` and `people/` pages only for things the DM actually described.
7. `bible/continuity/conflicts.md`: add every proper noun under **Spellings → Canonical** so later skills spell them right. Note anything the DM was unsure of under **Open**.

Everything here comes from the DM's own words, so it goes straight into canon. Cite `(setup interview, YYYY-MM-DD)`. Anything you inferred rather than heard is marked *proposed* or left *open*.

Save per playbook section 2. In Project-knowledge mode, give every file in full, then a numbered checklist of what to upload or replace.

## 4. Close
Reply with:
- what you filled in, in two or three lines
- the *open* items worth answering before the first prep, most useful first (at most five)
- the next step: "When you're ready for game night, say **prep next session**. After you play, paste your notes and say **chronicle the session**."

## Never
- Invent world lore, NPCs or rules and save them as canon.
- Put a hidden mechanic above a `## DM only` line.
- Copy book text into the bible beyond short rule summaries in your own words.
