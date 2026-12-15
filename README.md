# DM Starter Kit for Claude

A ready-made setup for running your own D&D campaign with Claude as your co-DM and campaign archivist. It's built for **5e with a lot of homebrew**, and it works in a normal **Claude chat Project** (no coding tools needed). There's an optional setup for Claude Code too.

## What it does

Running a campaign comes down to a loop, and the kit gives Claude a job at each step:

```
  set up once            before game night         after game night
┌──────────────┐      ┌───────────────────┐      ┌─────────────────────┐
│ Campaign     │ ───▶ │ Prep a session    │ ───▶ │ Chronicle it into   │ ──┐
│ setup        │      │ (plan doc)        │      │ canon (the archive) │   │
└──────────────┘      └───────────────────┘      └─────────────────────┘   │
                               ▲                                          │
                               └──────────────── next session ◀───────────┘
         Design (any time): world lore, an arc, a one-shot, a plot spine
```

| Skill | Say something like | What you get |
|---|---|---|
| **dm-campaign-setup** | "Set up my campaign" | A short interview, then your filled-in campaign profile (house rules and homebrew included) and starter bible files |
| **dm-prep-session** | "Prep next session" | One session plan: recap, scenes, NPC cards, encounters, loot, a continuity check |
| **dm-archivist** | "Chronicle last session, here are my notes" | The session written up, plus updated state, threads and NPC pages |
| **dm-design** | "Help me design the next arc" | Drafts for lore, arcs, adventures or a plot spine, for you to approve |

All four follow one shared rulebook, [`project/playbook.md`](project/playbook.md). The big rules:

- **The bible is the memory.** Your campaign lives in plain markdown files (the "bible"). Claude reads them every time, so it remembers what your table actually did.
- **Canon vs. drafts.** Plans and ideas are drafts. Something becomes canon only once it's played, or once you approve it. Only the archivist writes canon.
- **Official stat blocks first.** Claude starts from an official 5e (or SRD) stat block and reskins or tweaks it, and only builds from scratch for bosses or truly unique things.
- **Your homebrew wins.** Your house rules override the official rules, and Claude checks every plan against them.
- **Usable at the table.** NPC cards come with attitude, goal and ties. Roleplay beats stay short. Everything is cited and inventions are marked *proposed*.

## Get started

1. Follow **[SETUP.md](SETUP.md)**. It takes about 15 minutes.
2. In your Project, say **"Set up my campaign"** and answer the interview.
3. Before your next game, say **"Prep next session."**

To get new versions of the kit later, see **[UPDATING.md](UPDATING.md)**.

## What's in here

| Folder | What it is | Who changes it |
|---|---|---|
| `project/` | The Project instructions to paste in, and the shared playbook | The kit (you get updates) |
| `skills/` | The four skills, one folder each | The kit |
| `dist/` | The same skills as ready-to-upload `.zip` files | The kit |
| `bible-template/` | An empty campaign bible. **Copy it once** to make your own | You, after copying |
| `claude-code/` | Optional setup for Claude Code users | The kit |

Your campaign bible is **yours**. It lives outside this kit (in your Project, your own folder or your own repo), so kit updates never touch it.

## Coming later (optional)

These exist in the setup this kit was based on and may get added: battle maps from Dungeondraft asset packs, a print-ready layout pass for handouts and plans, an initiative and HP tracker sheet.

## A note on copyright

The kit contains no book text or stat blocks. Claude looks those up from the free SRD (via [Open5e](https://open5e.com)) or asks you to paste them from your own books or D&D Beyond.

## For the maintainer
Edit `project/playbook.md` and `skills/*/SKILL.md`, bump the `dm-starter-kit vX` line in each changed skill, add an entry to `project/CHANGELOG.md` saying what users must redo, then run `./scripts/build-skills.sh` and commit `dist/` with it.
