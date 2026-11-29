# ai-de-skills

A small spec-driven framework, built as skills for Claude Code and Codex.
The repo has two plugins for both tools. The repo root is the marketplace root.

- `aide` (`plugins/aide/`): the functional part, the technical part and the design part of the flow, and `aide-install`.
- `aide-dev` (`plugins/aide-dev/`): the development skills, the dev agents setup and `aide-dev-install`.

A user can install `aide` alone. `aide-dev` reads the files that `aide` writes (`specs/`, `architecture/`, `design/`),
but does not call `aide` skills. When a dev skill tells the user to run an `aide` skill, it says that the skill is in the `aide` plugin.

## Flow

The flow has three parts. They are separate.

- Functional part (steps 1 to 4): what to build and why. A non-technical person (product owner, manager,
  stakeholder) can do it. These skills never write technical design: no stack, system parts, APIs or databases.
- Technical part (step 5 and later): the `aide-architecture` skill, and later more technical skills.
  They read the functional files. If they find a conflict, they report it. They do not change functional files.
- Design part: the `aide-create-design-system` and `aide-create-ui-design` skills.
  They read the functional files. The design system is tech-agnostic: no framework, library or code.
  The mockups are plain HTML, as pictures of the UI, not production code. They do not change functional or technical files.

1. `aide-interview-me`: questions until the idea is clear. Output: a short brief.
2. `aide-create-spec`: high-level system spec and a feature list with IDs (F1, F2). Output: `specs/spec.md`.
3. `aide-create-feature`: detailed spec for one feature, with Gherkin scenarios. Output: `specs/feature/<ID>-<name>/spec.md`.
   Updates the feature status in the system spec.
4. `aide-create-tickets`: splits one confirmed feature into small functional tickets (1 to 8 per feature).
   Each ticket is one business capability with 1 to 6 scenarios. Output: `tasks/overview.md` in the feature folder, plus one file per ticket (local)
   or items created directly in the ticket system (JIRA, GitLab, GitHub, Azure DevOps). The user picks one.
5. `aide-architecture`: tech stack and system design for the whole system. Output: `architecture/architecture.md`
   (short, for the human) and detail files with high-level rules for the AI agents that write the code:
   code structure, interfaces, data model (only with a database) and conventions. The rules follow the chosen stack.
   Two modes: guided (non-technical user or prototype, AI decides) and expert (technical user decides from options).

Design part (runs any time after step 2):

- `aide-create-design-system`: design principles, tokens (color, type, spacing, shape, motion), component rules and UX patterns
  for the whole product. It reads the system spec, the feature specs and optional mood board images in `design/references/`,
  and analyzes the images by itself. Platform-aware (web, mobile, desktop), but no technology. No mockups.
  Output: `design/design-system.md` (short, for the human) and detail files for the designer and the agents that build the UI.
- `aide-create-ui-design`: high-fidelity mockups of the screens of one feature, as static HTML in `design/ui/`, with one frame
  per state and screen size, plus visual sheets of the components they use. It uses only the tokens and components of the design system.
  It checks each screen with a screenshot and fixes it. Optional PNG export with `scripts/export-png.sh` (needs a Chromium-based browser).
  The frontend engineer opens `design/ui/index.html` in a browser.

## Development skills

These skills are not steps of the flow. They are in the plugin `aide-dev`. The AI uses them during implementation. Their names start with `aide-dev-`.

- `aide-dev-implement`: builds one ticket with the three dev agents, in the main session. It starts the engineer once per role
  (in the order of the role map, for example backend, then frontend), then the reviewer, then QA.
  It sends findings back to the engineer, max 3 reviews and 3 QA runs. The agents cannot ask the user, so it asks for them.
  It does not commit. If the tool cannot start agents, it does the work of each agent itself.
- `aide-dev-code`: the steps of the engineer for one ticket in one role. It loads the skills and the references of the role,
  writes code and tests, and records each test run. It changes only the folders of its role. A change for another role goes under "Needs".
- `aide-dev-review`: the steps of the reviewer. It checks the change against the ticket, the architecture, the design and the skills of each role.
  Findings with a severity (blocker, major, minor). It does not change files.
- `aide-dev-qa`: the steps of QA. Focus on integration and e2e tests: each scenario has a test, and each test passes.
  If the "Runs" table of the test case file has valid proof for the current code, it does not run the tests again.
  Else it runs them if it can, or reports "not verified". It changes no code and no tests, only adds rows in "Runs".
- `aide-dev-create-tests`: the AI keeps a short contract of the e2e tests of one ticket, as "Given, When, Then" tables.
  Output: `tasks/tests/<ticket file name>` in the feature folder. The AI changes the file before the test code
  and logs each changed or removed case, so the user sees what is tested without reading code. E2e only, no unit tests.
  The "Runs" table holds the last test runs with the code state, as proof for QA.
  It can also check if the test code still matches the test cases.

## Dev agents

- `aide-setup-agents`: writes the three dev agents into the user project, for the tool it runs in. It reads the architecture
  and the design, makes one role per app (for example `backend` .NET and `frontend` React, or only `ios`), and links the team's own skills
  from the project skills folder to roles and agents (engineer, reviewer, qa). The user confirms before it writes. Run it again to update.
- The agents: `aide-dev-engineer`, `aide-dev-reviewer`, `aide-dev-qa`. Each is a short body that uses one dev skill and the role map.
  The bodies are in `plugins/aide-dev/skills/aide-setup-agents/assets/`. The plugin does not ship ready agents, because each project needs its own.
- The engineer works in one role at a time. The role map says what each role does, its folders, skills, references and commands.
- Claude Code: `.claude/agents/<agent>.md` with frontmatter. Only the aide skill of the agent is preloaded (`skills`), not the role skills.
  Codex: `.codex/agents/<agent>.toml` with `name`, `description`, `developer_instructions`. It gets the skills of the session.
- The role map is `references/aide-roles.md` in the agent folder. It has no frontmatter, so the tool does not load it as an agent.

## Other skills

- `aide-install` (plugin `aide`) and `aide-dev-install` (plugin `aide-dev`): copy the skills of their own plugin into a user project
  for the tool they run in (`.claude/skills/` for Claude Code, `.agents/skills/` for Codex), so the team commits them.
  Real files, no links, so it works on Windows. No question about the OS. Messages name only the tool the user runs in.
  The script is `scripts/install.sh --tool claude|codex` in the install skill. It does not copy the install skill itself.

## Plugin files

- Marketplaces: `.claude-plugin/marketplace.json` (Claude Code) and `.agents/plugins/marketplace.json` (Codex). Both list the two plugins.
- Each plugin folder has `.claude-plugin/plugin.json` (Claude Code), `.codex-plugin/plugin.json` (Codex) and `skills/`.
  Both tools use the same `skills/` folder. Do not copy the skills for each tool.
- When you release a change of a plugin, raise `version` in both `plugin.json` files of that plugin. Keep the same version in both.
- Check the Claude Code files with `claude plugin validate .` (marketplace) and `claude plugin validate plugins/<plugin>`.

## Folders in a user project

`specs/` holds the functional files. `architecture/` holds the technical files. `design/` holds the design files. Keep them apart.
One folder per feature. Later skills add more files to it, for example test cases.

```
specs/
  spec.md                          system spec (aide-create-spec)
  feature/
    F3-log-daily-hours/
      spec.md                      feature spec (aide-create-feature)
      tasks/
        overview.md                list of tickets with links (aide-create-tickets)
        F3-T1-log-hours-for-a-day.md   one file per ticket, only for local tickets
        tests/
          F3-T1-log-hours-for-a-day.md e2e test cases and test runs of one ticket (aide-dev-create-tests, during implementation)
architecture/
  architecture.md                  architecture (aide-architecture)
  code-structure.md                modules, layers, dependency rules (aide-architecture)
  interfaces.md                    API rules, API groups, events, external systems (aide-architecture)
  data-model.md                    entities and owner modules, only with a database (aide-architecture)
  conventions.md                   errors, validation, security, tests, libraries (aide-architecture)
design/
  design-system.md                 summary of the design system (aide-create-design-system)
  foundations.md                   tokens: color, type, spacing, layout, shape, elevation, motion, icons
  components.md                    components, variants, states, rules
  patterns.md                      navigation, screen types, forms, feedback, content
  references/                      mood board images (the user adds them)
    analysis.md                    notes on each image, direction, conflicts
  ui/
    index.html                     gallery of all screens and components (aide-create-ui-design)
    tokens.css                     tokens of foundations.md for the mockups
    components.css                 component classes for the mockups
    sheet.css, sheet.js            look and helper of the mockup pages, not part of the design
    components/
      button.html                  one sheet per component: variants, sizes, states, spec
    screens/
      F3-log-daily-hours/
        overview.md                screen list, flow, what to review
        day-view.html              one file per screen, one frame per state and screen size
        png/                       only after a PNG export
.claude/agents/                    dev agents for Claude Code (aide-setup-agents); .codex/agents/ for Codex
  aide-dev-engineer.md             engineer, one role at a time
  aide-dev-reviewer.md             reviewer, no file changes
  aide-dev-qa.md                   QA of integration and e2e tests
  references/
    aide-roles.md                  role map: roles, folders, skills, references, commands
```

## Folder rules

- Each skill name starts with `aide-`, for example `aide-create-spec`. The folder name is the same as the skill name.
  Development skills start with `aide-dev-`, for example `aide-dev-create-tests`.
- `plugins/<plugin>/skills/<name>/SKILL.md`: one folder per skill. Keep SKILL.md short. Put rules in `references/`.
  The skill names are unique across both plugins.
- `shared/writing-rules.md`: the source of the writing rules for all skills.
- Each skill has its own copy in `references/writing-rules.md`, so the skill works alone.
  After you change the shared file, copy it to each skill.
- `shared/scripts/install.sh`: the source of the install script. `aide-install` and `aide-dev-install` have a copy in `scripts/`.
  After you change the shared file, copy it to both.
- `shared/scripts/code-state.sh`: the source of the code state script. `aide-dev-create-tests` and `aide-dev-qa` have a copy in `scripts/`.
  After you change the shared file, copy it to both.
- Test project: use a project folder outside this repo, so this CLAUDE.md does not load there.
  In it, `.claude/skills/<name>` (Claude Code) and `.agents/skills/<name>` (Codex) are symlinks to `plugins/<plugin>/skills/<name>`.
  Run `plugins/aide/skills/aide-install/scripts/install.sh --link <project folder>` to add the links for each new skill. It links the skills of both plugins.

## Rules for skills

- Each skill works in Claude Code and in Codex. Both read the same `SKILL.md` format.
  Each SKILL.md has a short section "Claude Code and Codex". Keep it the same in each skill (`aide-dev-create-tests` and `aide-architecture` have one more line about the instructions file,
  `aide-create-design-system` has the same line and one more item about the image tool,
  `aide-create-ui-design` has the same line and two more items about the image tool and the browser tool,
  `aide-dev-code`, `aide-dev-review` and `aide-dev-qa` have the same line and one more item about the role map,
  `aide-dev-implement` has the same line and three more items about the agent files, how to start an agent and what to do without agents,
  `aide-setup-agents` has the same line and three more items about the skills folder, the agent folder and the sandbox,
  `aide-install` and `aide-dev-install` have one more item about the skills folder, the sandbox and the plugin).
- The plugin name in item 2 of the section: `/aide:aide-create-spec` in `aide` skills, `/aide:aide-create-spec` or `/aide-dev:aide-dev-code` in `aide-dev` skills.
- The dev agents run without the user. A skill that an agent uses must not ask the user when it runs as an agent.
  It writes the questions in its report. `aide-dev-implement` asks the user.
- `aide-create-design-system` and `aide-create-ui-design` are built and tested for Claude Code first. Test them in Codex before you call them ready there.
- The dev agents must work in Claude Code and in Codex. The Codex agent format is new. Test each change of the agent files in Codex.
- Do not name a tool of only one product in the steps. Write "the question tool", not `AskUserQuestion`.
  Name the tools of both products only in the section "Claude Code and Codex".
- Write skill names in the Claude Code form (`/aide-create-spec`). The section tells Codex to write `$` in place of `/`.
- The project instructions file is `CLAUDE.md` in Claude Code and `AGENTS.md` in Codex. Name both.
- Each output that a human reads follows `shared/writing-rules.md`.
- Outputs are short and tell the human what to review.
- Specs always go to separate Markdown files (`aide-create-spec` writes `specs/spec.md` by default).
  The user asks for changes in the chat, and the skill applies them to the file.
- Skills do not change tickets unless the user tells them to.
- Do not put links or names of source sites in skill files. Write the rules only.
  The standard names "ASD-STE100" and "WCAG 2.2" are allowed.
