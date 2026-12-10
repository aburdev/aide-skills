# Improvements

Use these rules to find, write and accept proposals for a better UI of an existing product.
The file is `aide-docs/design/improvements.md`. Each proposal can become tickets with `/aide-create-tickets <proposal ID>`.

## What to look for

Check the UI code and the screenshots against the design files, `accessibility.md` and `ux-principles.md`. Look for:

1. Accessibility problems: contrast below WCAG 2.2 AA, no focus state, touch targets that are too small, color as the only signal.
2. Values that are not tokens: colors, sizes, fonts or durations written in the code in place of a token.
3. Many values or many components for the same job. Example: 5 kinds of primary button.
4. Missing states: no empty, loading, error or disabled state where the user needs one.
5. UX problems: unclear navigation, forms without clear errors, actions without feedback.
6. Parts of the UI that make a planned feature hard to design. Use the features with the status "todo" in the system spec.

## Two kinds of proposals

1. Technical: the flows, the content of the screens and the messages stay the same. Only the code or the look changes.
   Examples: use the color tokens in place of fixed values, a higher contrast, a visible focus state.
   `/aide-create-tickets` makes technical tickets for it.
2. Functional: the user can do something new or different, or a screen shows other content or messages.
   Examples: a new empty state, a clear error message, a new navigation.
   The change goes to the feature spec first, then to functional tickets.

## Rules

1. Write only a real problem that you can show in the code or in a screenshot. Name the screen or the file.
2. Do not write problems of taste.
3. Max 10 proposals. Join small problems of the same kind into one proposal.
4. Give each proposal an ID: U1, U2, U3. Never change or reuse an ID later. A new proposal gets the next free ID.
5. Priority: "high" for accessibility problems that block a user, or a block for a planned feature. "medium" for a cost the team pays each week. "low" for the rest.
6. Size: "small" (one ticket), "medium" (2 to 4 tickets), "large" (5 or more tickets).
7. Set the status "proposed" for each new proposal. Never accept a proposal for the user.

## Template

````markdown
# <Product name>: design improvements

Source: UI code and screenshots of <today's date>, `aide-docs/design/design-system.md`

## Check these

- <Proposal where the kind or the priority is not clear.>

| ID | Proposal | Kind | Priority | Size | Status |
|----|----------|------|----------|------|--------|
| U1 | <title> | <technical or functional> | <high, medium or low> | <small, medium or large> | proposed |

## U1: <Title: the change, in a few words>

Status: proposed
Kind: <technical or functional>
Priority: <high, medium or low>
Size: <small, medium or large>
Tickets: -

Problem: <One or two sentences: what is wrong in the UI today.>
Where: <screens>, `<folder or file>`
Effect: <What this costs the users or the team.>
Change: <The proposed change, in one or two sentences.>
Rule: <The rule in the design files after the change, and the file. Or "no new rule".>
````

Order the proposals by priority. Max 12 lines per proposal.

## Accept a proposal

The user decides. When the user accepts a proposal:

1. Set "Status: accepted (<today's date>)" in the proposal and in the table.
2. If the proposal has a new rule or token, write it into the right design file now.
3. In that design file, write one line under the rule: "The UI does not follow this rule everywhere yet (<proposal ID>)."
4. Tell the user the next step:
   - Technical: "Next: run `/aide-create-tickets <proposal ID>`."
   - Functional: "Next: run `/aide-create-feature <ID>` to add the change to the feature spec."

When the user rejects a proposal, set "Status: rejected". Keep the proposal in the file, so the AI does not propose it again.

When all tickets of a proposal are done, set "Status: done (<today's date>)". Remove the line "does not follow this rule everywhere yet".
