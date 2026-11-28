# ai-de-skills

A small spec-driven framework, built as skills for Claude Code and Codex.
The repo is one plugin, `aide`, for both tools. The repo root is the plugin root and the marketplace root.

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

These skills are not steps of the flow. The AI uses them during implementation. Their names start with `aide-dev-`.

- `aide-dev-create-tests`: the AI keeps a short contract of the e2e tests of one ticket, as "Given, When, Then" tables.
  Output: `tasks/tests/<ticket file name>` in the feature folder. The AI changes the file before the test code
  and logs each changed or removed case, so the user sees what is tested without reading code. E2e only, no unit tests.
  It can also check if the test code still matches the test cases.

## Other skills

- `aide-install`: copies the skills into a user project for the tool it runs in (`.claude/skills/` for Claude Code,
  `.agents/skills/` for Codex), so the team commits them. Real files, no links, so it works on Windows. No question about the OS.
  Messages name only the tool the user runs in. The script is `skills/aide-install/scripts/install.sh --tool claude|codex`.
  It does not copy `aide-install`.

## Plugin files

- `.claude-plugin/plugin.json` and `.claude-plugin/marketplace.json`: Claude Code.
- `.codex-plugin/plugin.json` and `.agents/plugins/marketplace.json`: Codex.
- All four use the skills in `skills/`. Do not copy the skills for each tool.
- When you release a change, raise `version` in both `plugin.json` files. Keep the same version in both.
- Check the Claude Code files with `claude plugin validate .`.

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
          F3-T1-log-hours-for-a-day.md e2e test cases of one ticket (aide-dev-create-tests, during implementation)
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
```

## Folder rules

- Each skill name starts with `aide-`, for example `aide-create-spec`. The folder name is the same as the skill name.
  Development skills start with `aide-dev-`, for example `aide-dev-create-tests`.
- `skills/<name>/SKILL.md`: one folder per skill. Keep SKILL.md short. Put rules in `references/`.
- `shared/writing-rules.md`: the source of the writing rules for all skills.
- Each skill has its own copy in `skills/<name>/references/writing-rules.md`, so the skill works alone.
  After you change the shared file, copy it to each skill.
- Test project: use a project folder outside this repo, so this CLAUDE.md does not load there.
  In it, `.claude/skills/<name>` (Claude Code) and `.agents/skills/<name>` (Codex) are symlinks to `skills/<name>`.
  Run `skills/aide-install/scripts/install.sh --link <project folder>` to add the links for each new skill.

## Rules for skills

- Each skill works in Claude Code and in Codex. Both read the same `SKILL.md` format.
  Each SKILL.md has a short section "Claude Code and Codex". Keep it the same in each skill (`aide-dev-create-tests` and `aide-architecture` have one more line about the instructions file,
  `aide-create-design-system` has the same line and one more item about the image tool,
  `aide-create-ui-design` has the same line and two more items about the image tool and the browser tool,
  `aide-install` has one more item about the skills folder, the sandbox and the plugin).
- `aide-create-design-system` and `aide-create-ui-design` are built and tested for Claude Code first. Test them in Codex before you call them ready there.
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
