# Using the kit with Claude Code (optional)

Claude Code can read and write your bible folder directly, so it saves changes itself, and it can run the specialist passes as parallel subagents. You don't need any of this to use the kit in a normal Claude chat.

## 1. Lay out a campaign folder
```
my-campaign/
├── CLAUDE.md          ← copy from claude-code/CLAUDE.md in the kit
├── playbook.md        ← copy from project/playbook.md
└── bible/             ← copy of bible-template/, renamed
```
Making `my-campaign/` a git repo is a good idea: every chronicle becomes a commit you can review or undo.

## 2. Install the skills
Copy each skill folder into your personal skills folder so it works in every project:

```bash
# macOS / Linux, from the kit folder
./scripts/build-skills.sh            # puts a copy of the playbook inside each skill
mkdir -p ~/.claude/skills
cp -R skills/dm-* ~/.claude/skills/
```

```powershell
# Windows PowerShell, from the kit folder
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse -Force skills\dm-* "$HOME\.claude\skills\"
```
(The Windows copy works as is; `skills/*/playbook.md` is already built in the repo.)

Or put them in `my-campaign/.claude/skills/` to keep them with that one campaign.

## 3. Use it
Open Claude Code in `my-campaign/` and say "set up my campaign", "prep next session" and so on, the same as in chat.

### Subagents for the passes
In Claude Code, the prep and design skills can run the specialist passes as subagents:
- Run **Story** first and wait for it, then write `bible/drafts/sessions/S{N}/_facts.md` (the Shared facts list).
- Run the other passes in parallel, each writing its own file (`npcs.md`, `encounters.md`, …) to the drafts folder. Give each subagent the playbook's section 3 rules, the campaign profile path, the DM's inputs, and its output file.
- Run **Continuity** last, over every file in the folder.
- Merge into `plan.md` in the same folder.

## 4. Updating
```bash
cd dm-starter-kit && git pull
./scripts/build-skills.sh && cp -R skills/dm-* ~/.claude/skills/
cp project/playbook.md ../my-campaign/playbook.md
```
Check `project/CHANGELOG.md` for anything else to do.
