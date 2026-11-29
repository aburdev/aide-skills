# Tasks for the agents

Each agent starts with no memory of this session. The task must hold all it needs.
Start a new agent run for each task. Do not count on an agent to remember an older task.
Keep each task short: the agent reads the files itself. Do not copy the ticket or the spec into the task.

## Engineer

```markdown
Use the skill /aide-dev-code.

Ticket: <ticket ID>, <path of the ticket file or link>
Role: <role from the role map>
Other roles of this ticket: <roles before and after this one, or "none">
Answers from the user: <question and answer, or "none">

<Only for a fix:>
Fix these findings:
<the rows of the findings or gaps for this role, as they are in the report>

<Only for a role after the first one:>
Done before you: <role>: <one line from its report>. Needs for you: <the "Needs" lines for this role>.
```

## Reviewer

```markdown
Use the skill /aide-dev-review.

Ticket: <ticket ID>, <path of the ticket file or link>
Base commit: <ID from step 3, or "no git: review these files: <paths>">
Roles of the change: <roles>

<Only for a second review:>
Old findings to check first:
<the rows of the old findings>
```

## QA

```markdown
Use the skill /aide-dev-qa.

Ticket: <ticket ID>, <path of the ticket file or link>
Roles of the change: <roles>
Test proof from the engineers:
<role>: <the integration and e2e lines under "Tests" of the newest engineer report of this role, as they are, or "none">

<Only for a second QA:>
Old gaps to check first:
<the rows of the old gaps>
```

## Rules

1. In Codex, write `$` in place of `/` in the skill name.
2. Use the skill name from the skill list of the tool. A plugin skill can show as `/aide-dev:aide-dev-code`.
3. Give an agent only the findings of its role. Leave out minor findings, unless the user asks to fix them.
4. Test proof: copy the lines as they are. Do not change a result or a code state.
