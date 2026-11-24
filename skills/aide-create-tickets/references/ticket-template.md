# Ticket template

One ticket has the same content in a local file and in the ticket system.
A ticket must make sense alone, without the spec files. A developer or an AI builds it from the ticket only.

## Size limits

1. Max 60 lines per ticket, scenarios included.
2. Goal: 1 sentence. Out: max 2 lines.
3. 1 to 6 scenarios.

## Template

Copy the structure below. Replace the text in angle brackets.

````markdown
# <Ticket ID>: <Business capability>

Feature: <Feature ID> <Feature name> (<path of the feature spec>)
Depends on: <ticket or feature IDs, or "-">

## Goal

<One sentence: what the user can do when this ticket is done.>

## Out

- <What this ticket does not do, and which ticket does it.>

## Acceptance criteria

```gherkin
@<Feature ID> @<Ticket ID>
Feature: <Feature name>

  Scenario: <Scenario title, exactly as in the feature spec>
    Given ...
    When ...
    Then ...
```
````

## Rules for each part

1. Title: The business capability, from the user's point of view. Use the terms of the feature spec.
2. Status: The ticket has no status line. The status is in `tasks/overview.md` or in the ticket system.
3. Goal: Say what the user can do, not what the developer builds.
4. Out: Helps the developer to keep the change small. Leave out the section if nothing is near.
5. Acceptance criteria: Copy the scenarios exactly from the feature spec. Do not change the words.
   Copy the `Background` too, if the scenarios need it.
6. Do not add technical details. Technical tasks come after the architecture step.

## Example

````markdown
# F3-T1: Log hours for a day

Feature: F3 Log daily hours (specs/feature/F3-log-daily-hours/spec.md)
Depends on: F2

## Goal

The member logs hours on a project for one day and sees the day total.

## Out

- Change and delete of hours (F3-T2).

## Acceptance criteria

```gherkin
@F3 @F3-T1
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

  Scenario: Member cannot log hours on a closed project
    Given the project "Beta" is closed
    When the member logs 2 hours on project "Beta" for 20 November
    Then the member sees the message "Project Beta is closed"
```
````
