# aide-skills

A small spec-driven framework, built as skills. This repo is a plugin for Claude Code and for Codex.
The plugin name is `aide`.

## Skills

1. `aide-interview-me`: questions until the idea is clear. Output: a short brief.
2. `aide-create-spec`: system spec and a feature list. Output: `specs/spec.md`.
3. `aide-create-feature`: detailed spec for one feature, with Gherkin scenarios.
4. `aide-create-tickets`: splits one feature into small functional tickets.
5. `aide-architecture`: tech stack, system design and the rules for the code (structure, interfaces, data model, conventions).
   Output: `architecture/architecture.md` and detail files in `architecture/`.

Design skills (any time after the system spec):

- `aide-create-design-system`: design principles, tokens (color, type, spacing, shape, motion), component rules and UX patterns.
  It reads the specs and your mood board images in `design/references/`. Tech-agnostic, no mockups.
  Output: `design/design-system.md` and detail files in `design/`.
- `aide-create-ui-design`: high-fidelity mockups of the screens of one feature, as static HTML pages, plus a sheet for each component.
  Open `design/ui/index.html` in a browser. Optional PNG export (needs Google Chrome, Chromium, Microsoft Edge or Brave).

Other skills:

- `aide-dev-create-tests`: the AI uses it during implementation to keep a short list of the e2e test cases of one ticket.
- `aide-install`: copies the skills into your project, so your team can commit them.

## Install the plugin in Claude Code

In Claude Code, run:

```
/plugin marketplace add aburdev/aide-skills
/plugin install aide@aide-skills
```

Plugin skills show with the plugin name first, for example `/aide:aide-create-spec`.

## Install the plugin in Codex

In a terminal, run:

```bash
codex plugin marketplace add aburdev/aide-skills
```

Then start `codex`, open `/plugins` and install `aide`. Start a new session to use the skills.

## Install the skills in your project

Use this option if your team must have the same skills in the repo.

1. Install the plugin (see above).
2. In your project, run the `aide-install` skill: `/aide:aide-install` in Claude Code, `$aide:aide-install` in Codex.
3. The skill copies the skills for the tool you run it in: to `.claude/skills/` in Claude Code, to `.agents/skills/` in Codex.
   It writes real files, not links, so the project works on macOS, Linux and Windows.
4. Commit the folder. If your team uses both tools, run the skill in each tool.
5. You can turn off the plugin, so each skill shows only one time.

The Codex sandbox keeps `.agents/` read-only. Codex asks you to approve the install.
If your approval settings do not allow this, the skill gives you a command to run in a terminal.

You can also run the script without the plugin:

```bash
skills/aide-install/scripts/install.sh --tool claude /path/to/project
skills/aide-install/scripts/install.sh --tool codex /path/to/project
```

Options:

- `--tool claude` or `--tool codex`: the tool to install for.
- `--force`: replace aide skills that are already in the project. Changes made to them are lost.

## Run a skill

- Claude Code: type `/aide-create-spec` (or `/aide:aide-create-spec` from the plugin).
- Codex: type `$aide-create-spec`, or pick the skill with `/skills`.

You can also ask in plain words, for example "write the spec". The AI picks the skill from its description.
