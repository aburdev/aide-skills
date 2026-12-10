---
name: aide-dev-install
description: Copy the aide-dev skills (dev agents setup, implement, code, review, QA, e2e test contracts) from the aide-dev plugin into the current project, for the AI tool you run in, so the team can commit them and use them without the plugin. Use when the user says "install aide-dev in this project", "add the aide dev skills to the repo", "update the aide-dev skills in this project", or runs /aide-dev-install. Writes real files (no links), so the project works on macOS, Linux and Windows.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Install

Copy the aide-dev skills into the current project, for the tool you run in. Then the team commits them, and each person has the same skills.
The script writes real files, not links. So the project works on macOS, Linux and Windows. Do not ask about the operating system.

## Claude Code and Codex

This skill works in Claude Code and in Codex.

1. To ask closed questions, use the question tool you have: `AskUserQuestion` in Claude Code, `request_user_input` in Codex.
   If you have no question tool, ask in plain text with numbered options. Put the recommended option first.
   Then end your turn and wait for the answer. Do not pick an option for the user.
2. This file writes skill names in the Claude Code form, for example `/aide-create-spec`.
   In Codex, write `$` in place of `/`, for example `$aide-create-spec`.
   A plugin skill can show with the plugin name first, for example `/aide-dev:aide-dev-implement`. Use the name from the skill list of the tool.
3. The skills folder and the tool option of the script:
   In Claude Code, `.claude/skills/` and `--tool claude`. In Codex, `.agents/skills/` and `--tool codex`.
   A sandbox can block writes to the skills folder. Then run the command outside the sandbox, with the approval of the user.
   In Claude Code, set `dangerouslyDisableSandbox` to `true`.
   In Codex, set `sandbox_permissions` to `"require_escalated"` and put a short question in `justification`.
   To turn off the plugin in Claude Code: `claude plugin disable aide-dev@aide-skills --scope project`.
   In Codex: turn the plugin off in `/plugins`. This turns it off in all projects.

## Rules for all text you write

Read `references/writing-rules.md` before you write anything.
Apply it to every question and status update.
Write only about the tool you run in. Do not name the other tool, its folder or its commands.

## Step 1: Find the project

1. The project is the root of the current git repository. If there is no git repository, use the current folder.
2. If the user gives another folder, use that folder.
3. Tell the user the project folder in one line.

## Step 2: Check what is there

1. Look in the skills folder of the project for the skills of this plugin: the `aide-*` folders next to this skill. See "Claude Code and Codex".
2. If there are none, go to step 3.
3. If there are some, ask the user:
   - Update: replace them with the skills of this plugin. Changes made to them in the project are lost.
   - Add only the missing skills (recommended if the user changed a skill in the project).
   - Stop.

## Step 3: Run the script

1. The script is `scripts/install.sh` in the folder of this skill.
2. Run `bash <folder of this skill>/scripts/install.sh --tool <tool> [--force] <project folder>`.
   Add `--force` only if the user chose "Update" in step 2.
3. If the sandbox blocks the script, do not stop. Run the same command again outside the sandbox.
   The tool asks the user to approve it. See "Claude Code and Codex".
4. If the tool cannot ask for approval, or the user does not approve, give the user the full command in a code block.
   Tell the user to run it in a terminal, then run this skill again. Stop.
5. If there is no `bash` (for example on Windows without Git Bash), do the work of the script with the shell you have:
   copy each `aide-*` folder next to this skill, except this skill, to the skills folder of the project.
   Skip folders that are there, unless the user chose "Update".
6. If the script fails for another reason, show the error in one line. Stop.
7. Do not commit. The user decides when to commit.

## Step 4: Tell the user

Write max 6 lines:

1. The number of installed and skipped skills, from the last line of the script output.
2. The skills folder. Tell the user to commit it.
3. The project copies and the aide-dev plugin give the same skills. To see each skill only one time, the user can turn off the plugin.
   Give the way to do it. See "Claude Code and Codex".
4. Start a new session to load the skills.
5. To update the project copies later, run this skill again and choose "Update".
6. The next step in one line: "Next: run `/aide-setup-agents` to set up the dev agents."

## Language

Ask questions in the language the user writes in.
