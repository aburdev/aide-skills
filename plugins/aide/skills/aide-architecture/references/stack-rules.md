# Stack rules

Use these rules for each technical choice, in both modes.

## Order of preference

1. A rule from the business or the company: a constraint in the spec, a company standard. Always follow it.
2. What the system already uses. Do not change working technology without a strong reason.
3. What the team already knows.
4. Popular technology with good documentation and long-term support.
5. Technology that AI tools know well. This matters when AI writes much of the code.

## Keep it simple

1. Use the smallest number of parts that meets the needs.
2. Start with one application (a "modular monolith"). Split it into services only if a driver needs it:
   very different scale per part, separate teams, or separate release cycles.
3. Use one main database, unless a driver needs more.
4. Use managed services (hosted database, hosted login) instead of running them yourself, unless a constraint says no.
5. Do not add a part "for later". Add it when a feature needs it.
6. Each part must have a reason that points to a driver: a feature, a quality need or a constraint.

## Prototype

When the user builds a prototype:

1. Prefer one language for the whole system.
2. The system must run on one computer with one command.
3. Prefer free or cheap hosting.
4. Skip parts that only real production needs (for example a cache or a message queue). List them under "Later".

## Real project

When the system is for real users:

1. Each quality need has a clear answer: how the architecture meets it.
2. Plan for backups, logs and monitoring.
3. Plan at least 2 environments: test and production.
4. Plan how to release a new version and how to go back to the old one.

## Decisions that are hard to undo

Always list these in "Check these", with the reason:

1. The main language and framework.
2. The main database.
3. The cloud provider or hosting.
4. The login provider.
5. One application or several services.
6. The code structure style (for example clean architecture or vertical slices).
