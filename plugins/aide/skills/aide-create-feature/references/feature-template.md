# Feature template

## Size limits

1. Max 120 lines, scenarios included.
2. Each section outside the scenarios: max 6 bullets. Each bullet: max 1 sentence (2 if really needed).
3. 3 to 12 scenarios.
4. Delete a section if it has nothing to say. "Check these" and "Scenarios" are always present.
5. If the feature spec is over the limit, the feature is too big. Tell the user and suggest a split in the system spec.
6. Never add a technical section. Technical design is for the later architecture step.

## Template

Copy the structure below. Replace the text in angle brackets.

````markdown
# <ID>: <Feature name from the system spec>

Status: draft
System spec: <path of the system spec>
Depends on: <IDs, or "-">
Tickets: -

<Max 2 sentences: what the user can do when this feature is done.>

## Check these

- <Assumption or risky decision the human must confirm. Say why it matters in a few words.>

## Scope

In:
- <What this feature does.>

Out:
- <What this feature does not do. Name things a reader could expect. Say which feature does it, if one does.>

## Rules

- <Business rule, permission or limit, with a number if there is one.>

## Scenarios

```gherkin
@<ID>
Feature: <Feature name>

  Scenario: <Expected behavior>
    Given <start state>
    When <one action>
    Then <result someone can see>
```

## Data

| Field | Rule |
|-------|------|
| <field, in business words> | <what it is, required or not, limits, default> |

## Open questions

- <Question> (owner: <name or "user">)
````

## Rules for each section

1. Header: Leave "Tickets: -". The `aide-create-tickets` skill fills it in later.
2. Check these: List every "(assumed)" item and each decision that is risky or hard to undo. Max 6 items.
   If there are none, write "Nothing assumed. All items came from the spec or the user."
3. Scope: Stay inside the feature from the system spec. "Out" stops scope creep.
   If the user wants more than the system spec says, tell them it changes the system spec.
4. Rules: Each rule is short and testable. Each rule has at least one scenario.
   Do not repeat the scenarios in words. Write the rule once, and let the scenario show it.
5. Scenarios: Follow `gherkin-rules.md`. This is the most detailed part of the feature spec.
6. Data: Only the fields this feature adds or uses, in business words. No technical types, no tables or columns.
   Use the same names as the system spec and the other feature specs.
7. Open questions: Only real questions that are not answered. Give each one an owner.

## Example

````markdown
# F3: Log daily hours

Status: draft
System spec: aide-docs/specs/spec.md
Depends on: F2
Tickets: -

Team members log their work hours per day and project, and see their total for each day.

## Check these

- Hours use steps of 0.25 (assumed). Smaller steps make the reports hard to read.
- Members cannot change hours older than 30 days. This blocks late fixes.

## Scope

In:
- Log, change and delete own hours for a day.
- Day total for the member.

Out:
- Hours of other people (team leads see them in F4).
- Weekly or monthly views.

## Rules

- Max 24 hours per member per day, over all projects.
- Hours are more than 0, in steps of 0.25.
- Members can log hours only on active projects.
- Members can change or delete hours for the last 30 days only.

## Scenarios

```gherkin
@F3
Feature: Log daily hours

  Background:
    Given the member is in team "Core"
    And the project "Alpha" is active

  Scenario: Member logs hours for a day
    When the member logs 8 hours on project "Alpha" for 20 November
    Then the member sees 8 hours on "Alpha" for 20 November
    And the day total for 20 November is 8 hours

  Scenario: Member changes hours for a day
    Given the member has 8 hours on "Alpha" for 20 November
    When the member changes the hours on "Alpha" for 20 November to 6
    Then the day total for 20 November is 6 hours

  Scenario: Member deletes hours for a day
    Given the member has 8 hours on "Alpha" for 20 November
    When the member deletes the hours on "Alpha" for 20 November
    Then the day total for 20 November is 0 hours

  Scenario: Member cannot log more than 24 hours on one day
    Given the member has 20 hours on 20 November
    When the member logs 5 hours on project "Alpha" for 20 November
    Then the member sees the message "Max 24 hours per day"
    And the day total for 20 November stays 20 hours

  Scenario: Member cannot log hours on a closed project
    Given the project "Beta" is closed
    When the member logs 2 hours on project "Beta" for 20 November
    Then the member sees the message "Project Beta is closed"

  Scenario: Member cannot change hours older than 30 days
    Given the member has 8 hours on "Alpha" for 1 September
    And today is 20 November
    When the member changes the hours for 1 September to 6
    Then the member sees the message "You can change only the last 30 days"
```

## Data

| Field | Rule |
|-------|------|
| Day | A date, required, not in the future |
| Project | Required, must be an active project |
| Hours | Required, 0.25 to 24, in steps of 0.25 |

## Open questions

- Must the member see a warning above 10 hours per day? (owner: user)
````
