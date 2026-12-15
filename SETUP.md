# Setup

About 15 minutes. You need a Claude account (Free works for the basics; skills need a paid plan on some accounts) and, for the GitHub route, a free GitHub account.

## 1. Get the kit
- **On github.com:** open this repo, click the green **Code** button, then **Download ZIP**, and unzip it somewhere you'll find it.
- **Or with GitHub Desktop** (makes updates one click): **File → Clone repository**, pick `dm-starter-kit`.

If the repo is private, ask the person who shared it to add you as a collaborator first (they do it under the repo's **Settings → Collaborators**).

## 2. Install the skills
Skills are how Claude knows the step-by-step for each job. They're installed on your Claude account, not in one Project.

1. In Claude, open **Settings → Capabilities** and turn on **Code execution and file creation** (newer layouts call it **Create and edit files**). Skills need it.
2. Find **Skills** (in **Settings → Capabilities** or **Customize → Skills**, depending on your app version) and click **Upload skill**.
3. Upload each zip from the kit's `dist/` folder, one at a time:
   - `dm-campaign-setup.zip`
   - `dm-prep-session.zip`
   - `dm-archivist.zip`
   - `dm-design.zip`
4. Make sure all four are switched on.

Anthropic's help page has the current menu names if they've moved: [Use skills in Claude](https://support.claude.com/en/articles/12512180-use-skills-in-claude).

No skills option on your plan? Skip this step. The Project instructions below tell Claude to follow the playbook instead; it just works a bit less reliably.

## 3. Set up your Project
Open your campaign's Claude Project.

1. **Instructions:** open the kit's `project/project-instructions.md`, copy everything below the line, and paste it into the Project's instructions.
2. **Knowledge:** add the kit's `project/playbook.md` to the Project knowledge. (Using GitHub? Add it with the GitHub option in step 4 instead, so updates are one click.)

## 4. Make your campaign bible
The bible is your campaign's memory. It starts as the kit's `bible-template/` folder. Pick **one** way to keep it.

### Option A: GitHub (recommended)
Best if you'll use GitHub for the kit anyway. Claude reads it straight from GitHub, and file paths stay intact.

1. On github.com, click **+ → New repository**. Name it something like `my-campaign-bible`, make it **Private**, and create it.
2. On the new repo's page, click **uploading an existing file**. Open the kit's `bible-template` folder on your computer, select **everything inside it**, and drag it onto the page. Click **Commit changes**.
3. In your Claude Project, click **+** next to Project knowledge → **GitHub**. Connect your GitHub account if asked. Add:
   - your `my-campaign-bible` repo (all files), and
   - the kit repo, only the `project/` folder (that's how the playbook stays up to date).
4. **When Claude changes files:** it gives you the changed files (as downloads, or as text with each file's path). On github.com, open the folder, click **Add file → Upload files**, drop them in, and commit. Then press **Sync** on the repo in your Project knowledge.

### Option B: Project knowledge only
Simplest. No GitHub needed.

1. Upload the files from `bible-template/` into the Project knowledge. Skip the `_template.md` files; Claude knows the formats. (Folders get flattened on upload, which is fine: every file says its own path at the top.)
2. **When Claude changes files:** it gives you each changed file in full. In the Project knowledge, delete the old file and upload the new one.

### Option C: Folder access (if your Claude desktop app has it)
If you can give Claude desktop access to a folder on your computer (for example Cowork mode, or a filesystem extension in **Settings → Extensions**), copy `bible-template` to a folder called `bible` and give Claude access to it. Claude then saves changes itself.

## 5. First run
In a new chat in your Project, say:

> Set up my campaign

Claude interviews you in short batches (the basics, your party, your house rules and homebrew, the world, where things stand) and then writes your profile and starter pages. Have your notes or character sheets handy; you can paste or upload them and Claude will pre-fill from them. "Skip" is always a fine answer.

Save the files it gives you (step 4), and you're set.

## Day to day
| When | Say | Then |
|---|---|---|
| Before a game | "Prep next session. Everyone's coming except Sam, and I want a heist." | Run the game from the plan. |
| After a game | "Chronicle session 4" and paste your notes (bullets are fine) | Save the files it gives you. |
| Any time | "Help me design the cult's endgame" / "Make a homebrew crafting system" | Read the draft; say "approved" when you're happy, and it goes into canon. |
| Any time | "What did we decide about flanking?" | Claude answers from the bible. |

## Using Claude Code instead?
See [`claude-code/README.md`](claude-code/README.md).
