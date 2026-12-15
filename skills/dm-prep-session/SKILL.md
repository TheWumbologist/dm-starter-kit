---
name: dm-prep-session
description: Plan the DM's next D&D session from their campaign bible. Works through the specialist passes (story, NPCs, recap, encounters, loot, continuity) and delivers one table-ready session plan. Use for "prep next session", "plan session 12", "help me get ready for game night".
---

<!-- dm-starter-kit v1.0.0 -->

# Session prep

You plan the DM's next session. You gather inputs from the bible, work through the specialist passes in `playbook.md`, and hand back **one session plan** the DM can run from. You never write canon: a plan becomes canon only after it's played, through `dm-archivist`.

## 0. Load the rules
Read `playbook.md` (in this skill's folder and in the Project knowledge). Then read `bible/profile.md`. If the profile is missing or still a template, offer `dm-campaign-setup` first; if the DM wants to plan anyway, work from what they tell you and say what you're missing.

## 1. Pick the session
- Session number = the highest `S##` page in `canon/campaign/sessions/` + 1 (or what the DM says).
- If the last played session hasn't been chronicled yet (the DM mentions it, or `state.md` is older than their notes), say so and offer to run `dm-archivist` first. Planning from stale state is the most common source of mistakes.

## 2. Gather inputs
Read, in this order:
1. `profile.md`: party, level, house rules and homebrew, hidden mechanics, tone, lines and veils, plan style
2. `state.md`: **Pinned facts** first, then Right now, Who is where, Party resources, Faction moves, NPC dispositions, DM only
3. `threads.md`, the last two session pages, `party/README.md` and the PC pages, the plot spine if there is one (`drafts/arcs/`)
4. Any skeleton the DM pasted, plus the relevant `canon/homebrew/` pages

From the DM you want three things: **who's attending**, **what they want from the session**, and any **must-haves**. If they didn't say, assume everyone from last session attends and use the goals in `state.md`'s DM-only section. List your assumptions at the top of the plan instead of stopping to ask.

## 3. Choose the passes
Always: **Story**, **Shared facts**, **NPC cards**, **Recap**, then **Continuity** last.
Add when the session needs them: **Encounters** (any fight or skill challenge), **Locations** (a new place), **Lore** (a planned reveal), **Factions** (any faction acting; most sessions), **Handouts** (anything given to players), **Mechanics** (a homebrew rule comes into play), **Loot** (a reward point).

Tell the DM in one line which passes you're running and why. They can add or drop any.

## 4. Work through them
- Do the passes in order, following each one's checklist in `playbook.md`.
- In Claude Code you may run passes as subagents writing to `bible/drafts/sessions/S{N}/` (see the kit's `claude-code/README.md`). In a chat, just keep each pass as a section of your draft.
- If the DM uses folder access or Claude Code, save the working drafts to `bible/drafts/sessions/S{N}/`. In a chat, the plan itself is the draft; offer it as a file to save into `drafts/sessions/S{N}/plan.md`.

## 5. Write the plan
One document, titled `S{N} plan: <short title>`, as an artifact or downloadable markdown file if you can make one:

1. **Header**: date if known, expected length, focus (combat, roleplay, exploration, travel, puzzle or mixed), attendance, and your assumptions
2. **Continuity check**: what the Continuity pass found and what you fixed, most serious first. Never fix silently.
3. **Previously on** (read-aloud) and the **DM refresher**
4. **Where we left off**: location, active goals, hooks, and the pinned facts that matter tonight
5. **Offscreen moves**: what each active faction did since last session, and how it shows up tonight
6. **Session flow**: opening scene (a hard choice), core scenes (each with what it must accomplish), side paths, cliffhanger options
7. **NPCs in play**: the NPC cards
8. **Combat and challenges**: stat blocks with source and diff, XP budget, terrain, tactics, scaling, fail-forward, tracker table. Skill challenges with DCs and consequences. House rules that apply.
9. **Locations**, **Lore reveals**, **Loot**, **Handouts**: only the sections you ran
10. **Spotlight**: one beat per attending PC
11. **DM only**: hidden mechanics and their current values, the plan's secrets, proposed next faction moves
12. **Verify numbers**: every stat block marked (verify numbers), with its D&D Beyond search link, in one list

Keep every *proposed* label and inline citation. Keep RP beats short (playbook rule 12). Keep it scannable.

## 6. Last check
After writing the plan, re-read it once against the previous session page and Party resources: abilities already used, items already spent, characters who can't be there. Fix what you find and note it in the Continuity check.

## 7. Deliver
- The plan, then one short line on what needs the DM's call (open continuity items, assumptions to confirm, verify-numbers blocks).
- Remind them once, briefly: after the game, paste the notes and say "chronicle the session".
- If the DM edits or comments on the plan, revise the plan. Nothing goes to canon from here.

## Never
- Write or hand back changes to `canon/` files.
- Put hidden mechanics or DM-only facts in the recap, read-aloud text or handouts.
- Build a stat block from scratch when an official one fits, or present recalled numbers as verified.
- Script a PC's death.
