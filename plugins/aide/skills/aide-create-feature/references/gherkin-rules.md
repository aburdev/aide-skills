# Gherkin rules

Write the scenarios in Gherkin: `Given`, `When`, `Then`.
The scenarios define what the feature does. Developers build to them, testers test them, and `aide-create-tickets` uses them.

## Structure

1. Put all scenarios in one `gherkin` code block in the feature spec.
2. Start the block with `Feature: <feature name from the spec>`, and add the tag `@<ID>` on the line above it.
   If a scenario already works in the code, add the tag `@built` on the line above the scenario. A new or changed scenario has no `@built` tag.
3. Use English keywords: `Feature`, `Background`, `Scenario`, `Scenario Outline`, `Examples`, `Given`, `When`, `Then`, `And`.
4. Do not use `But`. Use `And` with a clear step.

## One scenario

1. One scenario tests one behavior.
2. `Given` sets the start state. `When` is the one action. `Then` is the result that someone can see.
3. Use only one `When` per scenario. If you need two actions, write two scenarios.
4. Use `And` to add more steps of the same kind.
5. Max 6 steps per scenario. Max 15 words per step.
6. The scenario title says the expected behavior: "Member cannot log more than 24 hours on one day".
   Not "Test hours validation" or "Scenario 3".
7. Each scenario title is unique in the feature. `aide-create-tickets` uses the titles to link tickets to scenarios.

## Words in the steps

1. Describe what happens, not how the user clicks.
   Good: `When the member logs 8 hours on project "Alpha" for 20 November`.
   Bad: `When the member clicks the "Hours" field and types "8" and clicks "Save"`.
2. Use the role names from the system spec: "the member", "the team lead". Do not use "I" or "the user" if the spec has roles.
3. Use real example values: numbers, dates and names of things (projects, groups). Not "some hours" or "a valid project".
4. Use the same terms as the system spec and the other feature specs. One word for one meaning.
5. `Then` describes a result that a person or another system can see: a message, a list, a file, a status.
   Do not check inside the system: no "a row is saved in the database", no "the method is called".
6. Use business words that a product owner understands. No API calls, status codes, database terms or code names.
7. Write UI details (button names, page names) only if the feature is about the UI and the name matters.

## People in the steps

1. Name each person by their role: "the admin", "the member". Do not give people names like "Anna" or "Maria".
   A reader must not have to remember who has which role.
2. If the spec has no role for the person, use "the user".
3. If a scenario has two people with the same role, call the second one "another member".
4. If a person does not have a role, say it in the step: "a user without the admin role".
5. Good:
   `Given a user has no roles`
   `When the admin gives the user the role "knowledge editor"`
   `Then the list of users shows the user with the role "knowledge editor"`
6. Bad: `Given Maria is an admin`, then `When Maria gives Anna the role "knowledge editor"`.

## Shared start state

1. Use `Background` only when all scenarios in the feature start with the same `Given` steps.
2. Max 3 steps in a `Background`.

## Same behavior, different data

1. Use `Scenario Outline` with `Examples` when the steps are the same and only the values change.
2. Max 6 rows in `Examples`. Each row tests a different case, not the same case again.

## What to cover

1. The main success case first.
2. Each business rule from the feature spec has at least one scenario.
3. Each permission rule: one scenario for who can, one for who cannot (if it matters).
4. Likely error cases: wrong input, empty input, limits, missing data, a service that is down.
   Do not write scenarios for cases that cannot really happen.
5. Each scenario belongs to an "In" item of the feature scope. If not, remove it or add the item to the scope.

## Example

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

  Scenario: Member cannot log more than 24 hours on one day
    Given the member has 20 hours on 20 November
    When the member logs 5 hours on project "Alpha" for 20 November
    Then the member sees the message "Max 24 hours per day"
    And the day total for 20 November stays 20 hours

  Scenario Outline: Member cannot log hours with a wrong value
    When the member logs <hours> hours on project "Alpha" for 20 November
    Then the member sees the message "<message>"

    Examples:
      | hours | message                     |
      | 0     | Enter more than 0 hours     |
      | -2    | Enter more than 0 hours     |
      | 2.33  | Use steps of 0.25 hours     |
```
