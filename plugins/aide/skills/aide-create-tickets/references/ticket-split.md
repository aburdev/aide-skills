# Ticket split

Use these rules to split one feature into tickets.

## What a ticket is

1. A ticket is one business capability: a group of actions that belong to the same business logic.
2. Actions belong to the same business logic when they work on the same business object and follow the same business rules.
3. A ticket works from start to end for the user. It is not "the screen part" or "the server part".
   The engineer plans the technical parts of a functional ticket. Technical tickets are only for improvement proposals (`technical-tickets.md`).
4. A ticket has 1 to 6 scenarios from the feature spec.
5. A developer, or an AI, can build it as one code change that a human can review in one sitting.
6. A tester, human or AI, can check it alone with its scenarios.

## Keep together

Put actions in the same ticket when:

1. They are opposite actions on the same thing: log in and log out, deactivate and reactivate, connect and remove.
2. One action has no use without the other. Example: a session that a user cannot end.
3. They share the same business rules. Example: log in, log out and the session time limit all follow the session rules.
4. A rule protects the action. Example: "Member cannot log more than 24 hours on one day" goes with "Log hours for a day".

## Keep apart

Put actions in separate tickets when:

1. They work on a different business object. Example: the profile is not the session.
2. They have their own business rules. Example: change password has rules for the old and the new password.
3. They only come one after the other in the user flow. The order of screens is not a reason to join them.
   Example: the user edits the profile right after the first login. Edit profile is still a separate ticket.
4. A different role does them for a different goal. Example: a user logs in, an admin sets who can log in.

## Example

A feature "Account access" has these actions: log in, log out, session time limit, edit profile, change password.

1. Log in and log out: one ticket. Log in, log out and the time limit follow the same session rules.
2. Edit the profile: a separate ticket. The profile is a different business object.
   It comes right after the first login, but the order is not a reason to join.
3. Change the password: a separate ticket. It has its own rules.

## Title

1. The title names the business capability from the user's point of view: "Log hours for a day".
2. Use "and" only to join opposite actions on the same thing: "Log in and log out".
3. If the title needs "and" to join two different things, split the ticket.

## When a ticket is too big

1. If one business capability has more than 6 scenarios, split it at a clear line.
2. Put the main action and its rules first. Put the follow-up actions in the next ticket.
   Example: "Log hours for a day", then "Change and delete hours".
3. Never split opposite actions on the same thing to make a ticket smaller.

## Coverage

1. Each scenario of the feature spec is in exactly one ticket. Not in zero, not in two.
   Exception: a scenario with the tag `@built` already works in the code. It is in no ticket.
   If all scenarios have the tag `@built`, there is nothing to build. Tell the user and make no tickets.
2. Each rule of the feature spec has its scenario in a ticket.
3. A ticket never has a behavior that is not in the feature spec.
   If one is needed, the feature spec is not complete. Tell the user.

## Order and dependencies

1. The first ticket is the main success case. After it, the user can try the feature.
2. Then the other capabilities, the most useful first.
3. A ticket depends only on tickets that come before it.
4. Write a dependency only when a ticket really needs another one.
   Example: you cannot change hours before you can log them.
5. A dependency on another feature uses its ID ("F2") or its ticket ID ("F2-T1").

## How many tickets

1. A feature usually has 1 to 5 tickets. Never more than 8.
2. Fewer, larger tickets that each hold one business logic are better than many small tickets.
3. If you need more than 8, the feature is too big. Tell the user and suggest a split in the system spec.

## What is not a ticket

1. Technical work: "Set up the database", "Build the API", "Write the tests", "Refactor".
   A refactor of existing code can be a technical ticket, from an accepted improvement proposal.
2. A part of a capability that a tester cannot check alone: "Add the hours field".
3. One action of a pair, when the other action is in a different ticket: "Log out" alone.
4. Documentation or deployment.
