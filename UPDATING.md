# Getting updates

The kit gets improved over time. Updates only ever change kit files (skills, playbook, instructions, templates). **Your bible is never touched**, because it lives in your own Project or repo.

Every release is listed in [`project/CHANGELOG.md`](project/CHANGELOG.md), with exactly what to redo.

## Check whether you're up to date
Ask Claude in your Project:

> Check for kit updates.

If the kit's `project/` folder is synced from GitHub, Claude compares the changelog with the version line in your installed skills and tells you what changed and which steps to take. (Press **Sync** on the kit in your Project knowledge first so it sees the newest changelog.)

## Update, step by step

| What changed (the changelog says) | What you do |
|---|---|
| **Playbook** (`project/playbook.md`) | GitHub route: press **Sync** on the kit in Project knowledge. Otherwise delete the old `playbook.md` from Project knowledge and upload the new one. |
| **Project instructions** | Copy the new text from `project/project-instructions.md` into the Project's instructions. |
| **A skill** | Download the new zip from `dist/`, then in **Skills** delete the old version and upload the new one. |
| **Bible template** | Nothing required. The changelog says if there's a new page or section worth adding to your bible; Claude can add it for you ("add the new X section to my bible"). |

## Getting the new files
- **GitHub Desktop:** open the kit and click **Fetch origin**, then **Pull origin**. The new files are in the same folder as before.
- **No GitHub Desktop:** download the ZIP again (**Code → Download ZIP**) and use the files from it.
- **Synced into your Project:** pressing **Sync** covers the playbook and changelog. Skills still need the zip re-uploaded, because they live on your account, not in the Project.

## Can Claude pull from GitHub for me?
Partly. In a Claude chat, the GitHub connector **reads** repos into Project knowledge; it can't write files to your computer or to Claude's skill settings. So:
- **Playbook and changelog:** yes, through Sync.
- **Skills:** no, re-upload the zip (it takes a minute).
- **If you use Claude Code:** yes, fully. `git pull` and re-run the install step in [`claude-code/README.md`](claude-code/README.md).
