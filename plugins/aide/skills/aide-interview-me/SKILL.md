---
name: aide-interview-me
description: Interview the user about an idea, feature or change until it is clear, then write a short idea brief. Use when the user says "interview me", "ask me questions", "help me think through this idea", "clarify this feature", or wants to shape an idea before a spec, plan or ticket. Also use when a request is too vague to start work and the user wants to talk it through.
license: Apache-2.0
metadata:
  author: Avram Burdev
  source: https://github.com/aburdev/aide-skills
---

# Interview me

Ask the user questions until their idea is clear. Then write a short brief that a human can read in 2 minutes.

The goal is a clear idea, not a long document. Ask few, good questions. Write little.

## Claude Code and Codex

This skill works in Claude Code and in Codex.

1. To ask closed questions, use the question tool you have: `AskUserQuestion` in Claude Code, `request_user_input` in Codex.
   If you have no question tool, ask in plain text with numbered options. Put the recommended option first.
   Then end your turn and wait for the answer. Do not pick an option for the user.
2. This file writes skill names in the Claude Code form, for example `/aide-create-spec`.
   In Codex, write `$` in place of `/`, for example `$aide-create-spec`.
   A plugin skill can show with the plugin name first, for example `/aide:aide-create-spec`. Use the name from the skill list of the tool.

## Rules for all text you write

Read `references/writing-rules.md` before you write the first question.
Apply it to every question, status update and to the brief.

## Step 1: Get the idea

1. If the user already described the idea, use that. Do not ask them to repeat it.
2. If not, ask one open question: "Describe your idea in your own words. What do you want, and why?"
3. If the user gives a ticket key or URL (JIRA, GitLab, Azure DevOps, GitHub), read it with the tools you have.
4. If the idea is about this codebase, look at the related code. Keep it short: only what helps you see what already works.
5. Do not ask what you can find in the code or the ticket. Tell the user what you found in one or two lines.

## Step 2: Make a hidden plan

1. Read `references/question-areas.md`.
2. For each area, decide: clear, unclear, or not relevant for this idea.
3. Keep this plan to yourself. Do not show the list of areas to the user.

## Step 3: Ask questions

Ask in a loop until the stop rule in step 4 is true.

1. Ask the question whose answer changes the idea most. Start with "why" and scope, not details.
2. Ask one question per message.
   Exception: use one call of the question tool with up to 3 closed questions if they are on the same topic.
3. Keep each question to 1 or 2 short sentences. Use business words, not technical words.
   The user can be a non-technical person. Technical design is for a later architecture step.
4. Give your own guess or recommendation with the question. Then the user can say "yes" and move on.
   Example: "Who can delete a project? I suggest: only the owner."
5. Use the question tool when the answer is a choice. Put your recommended option first.
   Use a plain-text question when the answer is open.
6. Ask for a real example when an answer is abstract: "Give me one real case where this happens."
7. Ask for numbers when size matters: how many users, how much data, how fast.
8. After each answer, update your hidden plan. Never ask a question that is already answered.
9. Say it when you see a problem: a contradiction, a risk, or scope that is too big. Suggest a smaller first version.
10. If the user says "I don't know" or "decide later", record it as an open question and move on.
11. Every 5 questions, show a status in max 4 lines: what is clear, what is still open.

## Step 4: Stop rule

Stop asking when one of these is true:

1. Each must-have area in `references/question-areas.md` is clear, out of scope, or recorded as an open question.
2. The user says "stop", "enough" or "write it".

Do not ask questions only to fill areas that are not relevant.
A small idea needs 3 to 8 questions. A normal feature needs 8 to 15.
If you need more than 20, tell the user the idea is probably too big. Suggest how to split it.

## Step 5: Write the brief

1. Read `references/brief-template.md`.
2. Write the brief in the template. Respect the size limits.
3. Write only facts from the interview. Mark each guess you made with "(assumed)".
4. List every "(assumed)" item and every risky decision in the "Check these" section at the top.
   This section tells the human what to review. It is the most important part of the brief.
5. Do the final check in `references/writing-rules.md`.
6. Show the brief in the chat.

## Step 6: Confirm and save

1. Ask: "Is this correct? Tell me what to change."
2. Change the brief until the user confirms it. Show only the changed lines, not the full brief each time.
3. After the user confirms, ask where to keep it:
   - Keep it in the chat only (default).
   - Save it to a file. Suggest `aide-docs/specs/brief.md`. The user can give another path.
   - Put it in a ticket. Use this only if you have a tool for the ticket system.
4. Do not write files to the repo, and do not change tickets, unless the user tells you to.
5. Tell the user the next step in one line:
   "Next: run `/aide-create-spec` to turn this brief into a system spec."
   If the idea is one feature only, say "Next: run `/aide-create-feature`" instead.

## Language

1. Ask questions in the language the user writes in.
2. Write the brief in English, unless the user asks for another language.
