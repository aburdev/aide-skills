# Final report

Write it in the chat. Max 15 lines. Do not copy the agent reports.

## Template

```markdown
<Ticket ID>: <done, done with open items, or stopped>

- Roles: <role> (<number> files), <role> (<number> files)
- Review: <pass or fix> after <number> rounds. Open minor findings: <number, or "none">
- QA: <pass, fail or not verified>. <one line: tests and result, or what is missing>
- Test cases: `<path of the test case file>`. <number> rows with "Review: new" or "changed".

Check these:
- <assumption of an engineer, a minor finding, a rule break the user allowed, or a "not verified" gap>

Not committed. Review the change, then commit.
```

## Rules

1. "done": the review passed and QA passed.
2. "done with open items": the review passed and QA is "not verified", or minor findings are open.
3. "stopped": a loop hit its limit, or the user stopped the flow. Say where it stopped.
4. Max 5 items under "Check these". Put the most important first.
