# Flow rules

Use these rules each time an agent report comes back.

## Engineer report

1. Status "done": go to the next role. After the last role, go to the review.
2. "Questions": ask the user with the question tool. Then start the engineer again for the same role, with the answers.
3. "Needs" for a role that comes later: give these lines to that role in its task.
4. "Needs" for a role that is not in the plan: add the role to the plan, in the order of the role map. Tell the user in one line.
5. "Needs" for a role that is already done: start the engineer again for that role, after the current role.
6. "Rule breaks": stop. Show the rule and the reason to the user. Ask: "Allow it for this ticket", "Find another way" or "Stop".
   Give the answer to the engineer in a new task.
7. Status "blocked" with "Problems": show the problems to the user. Ask what to do.
8. "Assumptions": keep them. Put them in "Check these" of the final report.

## Review report

1. Verdict "pass": go to QA.
2. Verdict "fix": send the blocker and major findings to the engineer of each role. See step 6 of the skill.
3. Keep the minor findings. Put them in the final report.
4. If a finding says a rule of the architecture or the design is wrong, do not fix the rule. Tell the user.

## QA report

1. Verdict "pass": go to the final report.
2. Verdict "fail": send each gap to the role in "Who fixes". See step 7 of the skill.
3. Verdict "not verified": tell the user what is missing. Do not loop.

## Limits

1. Max 3 reviews and max 3 QA runs for one ticket.
2. If a loop does not get smaller (the same finding comes back two times), stop it early. Ask the user.
3. Never tell an agent to remove or weaken a test to make it pass.
4. Never tell an agent to change `aide-docs/specs/`, `aide-docs/architecture/` or `aide-docs/design/`. If they are wrong, tell the user.
