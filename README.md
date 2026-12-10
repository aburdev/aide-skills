# aide-skills

A small spec-driven framework, built as skills for Claude Code and Codex. This repo has two plugins:

- `aide`: from the idea to the specs, the tickets, the architecture and the design.
- `aide-dev`: dev agents (engineer, reviewer, QA) that build the tickets. Install it only if you want the AI to write the code.

The specs, the architecture and the design go in one folder, `aide-docs/`, in your project root.

## Skills of the aide plugin

1. `aide-interview-me`: questions until the idea is clear. Output: a short brief.
2. `aide-create-spec`: system spec and a feature list. Output: `aide-docs/specs/spec.md`.
3. `aide-create-feature`: detailed spec for one feature, with Gherkin scenarios.
4. `aide-create-tickets`: splits one feature into small functional tickets. After the architecture, it also splits an accepted improvement proposal into technical tickets.
5. `aide-architecture`: tech stack, system design and the rules for the code (structure, interfaces, data model, conventions).
   Output: `aide-docs/architecture/architecture.md` and detail files in `aide-docs/architecture/`.

Design skills (any time after the system spec):

- `aide-create-design-system`: design principles, tokens (color, type, spacing, shape, motion), component rules and UX patterns.
  It reads the specs and your mood board images in `aide-docs/design/references/`. Tech-agnostic, no mockups.
  Output: `aide-docs/design/design-system.md` and detail files in `aide-docs/design/`.
- `aide-create-ui-design`: high-fidelity mockups of the screens of one feature, as static HTML pages, plus a sheet for each component.
  Open `aide-docs/design/ui/index.html` in a browser. Optional PNG export (needs Google Chrome, Chromium, Microsoft Edge or Brave).

Existing code (brownfield):

- `aide-adopt-codebase`: for a project that already has code. It scans the code and the docs, writes three short scan files,
  and then runs `aide-create-spec`, `aide-architecture` and `aide-create-design-system` on them.
  The specs, the architecture and the design system then describe the system as it is.
  `aide-docs/architecture/improvements.md` and `aide-docs/design/improvements.md` list proposals to improve the code. You pick the proposals,
  and `aide-create-tickets` makes technical tickets for them. Then continue with new features as usual.

Other skills:

- `aide-install`: copies the `aide` skills into your project, so your team can commit them.

## Skills of the aide-dev plugin

Use them after the architecture. They read the files of `aide`, but you can also write these files yourself.

- `aide-setup-agents`: sets up three dev agents for your project: `aide-dev-engineer`, `aide-dev-reviewer` and `aide-dev-qa`.
  It reads the architecture and the design, finds the roles of your system (for example backend .NET and frontend React, or only iOS Swift)
  and links your own skills (for example `react-rules`, `dotnet-rules`) to the right role and agent.
  Put your skills in the skills folder of the project first: `.claude/skills/` in Claude Code, `.agents/skills/` in Codex.
  Output: the agent files and a role map in `.claude/agents/` (Claude Code) or `.codex/agents/` (Codex). Commit them.
- `aide-dev-implement`: builds one ticket. The engineer writes the code once for each role, the reviewer reviews it,
  QA checks the integration and e2e tests. Findings go back to the engineer until the review and QA pass. It does not commit.
- `aide-dev-code`, `aide-dev-review`, `aide-dev-qa`: the steps of each agent. You can also run them by hand.
- `aide-dev-create-tests`: the AI uses it during implementation to keep a short list of the e2e test cases of one ticket.
  The engineer reports each test run with the code state. QA does not run the tests again if they already ran on the same code.

- `aide-dev-install`: copies the `aide-dev` skills into your project, so your team can commit them.

## Install the plugins in Claude Code

In Claude Code, run:

```
/plugin marketplace add aburdev/aide-skills
/plugin install aide@aide-skills
/plugin install aide-dev@aide-skills
```

Skip the last line if you do not want the dev skills.
Plugin skills show with the plugin name first, for example `/aide:aide-create-spec` or `/aide-dev:aide-dev-implement`.

## Install the plugins in Codex

In a terminal, run:

```bash
codex plugin marketplace add aburdev/aide-skills
```

Then start `codex`, open `/plugins` and install `aide`, and `aide-dev` if you want the dev skills. Start a new session to use the skills.

## Install the skills in your project

Use this option if your team must have the same skills in the repo.

1. Install the plugins (see above).
2. In your project, run the `aide-install` skill: `/aide:aide-install` in Claude Code, `$aide:aide-install` in Codex.
   For the dev skills, also run `aide-dev-install`: `/aide-dev:aide-dev-install` in Claude Code, `$aide-dev:aide-dev-install` in Codex.
3. The skill copies the skills for the tool you run it in: to `.claude/skills/` in Claude Code, to `.agents/skills/` in Codex.
   It writes real files, not links, so the project works on macOS, Linux and Windows.
4. Commit the folder. If your team uses both tools, run the skill in each tool.
5. You can turn off the plugins, so each skill shows only one time.

The Codex sandbox keeps `.agents/` read-only. Codex asks you to approve the install.
If your approval settings do not allow this, the skill gives you a command to run in a terminal.

You can also run the script without the plugin:

```bash
plugins/aide/skills/aide-install/scripts/install.sh --tool claude /path/to/project
plugins/aide-dev/skills/aide-dev-install/scripts/install.sh --tool claude /path/to/project
```

Use `--tool codex` for Codex. Each script copies the skills of its own plugin.

Options:

- `--tool claude` or `--tool codex`: the tool to install for.
- `--force`: replace aide skills that are already in the project. Changes made to them are lost.

## Run a skill

- Claude Code: type `/aide-create-spec` (or `/aide:aide-create-spec` from the plugin).
- Codex: type `$aide-create-spec`, or pick the skill with `/skills`.

You can also ask in plain words, for example "write the spec". The AI picks the skill from its description.
