# Modes

The skill has two modes. The mode changes who decides, which questions you ask and how you write.

## Guided mode

For a person without technical knowledge, or for a fast prototype.

Who decides:
1. You make all technical choices. The user does not need to understand them.
2. Choose simple, common technology with the rules in `stack-rules.md`.
3. Mark each choice "(chosen by AI)". List the choices that are hard to undo in "Check these".

Questions (max 5, business words only):
1. Is this a prototype to try the idea, or a system for real users?
2. Does the company already use a cloud provider or hosting? Which one?
3. Who keeps the system running after it is built: you, a company IT team, or nobody yet?
4. Is there a monthly budget for hosting? About how much?
5. Does the team already know a programming language or framework?

Skip a question if the functional files already answer it.

How to write:
1. Write for a reader with no technical knowledge.
2. Explain each technical name in a few words the first time: "PostgreSQL (a database)".
3. Give each choice a reason in business words: "cheap to host", "easy to find developers".
4. Leave out the "Decisions" section. The reasons in the tech stack table are enough.
5. Max 60 lines.

## Expert mode

For technical users in a real project: an architect, a tech lead or a senior developer.

Who decides:
1. The user decides each important decision.
2. For each one, give 2 or 3 options, each with one line on the trade-off. Recommend one.
3. Small decisions with one clear answer: make them yourself and mark them "(chosen by AI)".

Questions (max 10, technical words are fine):
1. Company standards: languages, frameworks, cloud, databases and code structure styles that are allowed or required.
2. Team: skills, size, who runs the system in production.
3. Hosting: cloud provider, regions, on-premises rules.
4. Scale: users, requests per second, data size, growth in the next 2 years.
5. Availability and recovery: allowed downtime, backup and restore needs.
6. Security and compliance: login provider, data protection laws, audit needs.
7. Integrations: protocols, formats and limits of the other systems.
8. Delivery: CI/CD tools, environments, release process.
9. Operations: logging, monitoring and alerting tools.
10. Build or buy: parts that a ready product or managed service can cover.

Skip a question if the functional files or the code already answer it.

How to write:
1. Use precise technical terms. Do not explain common terms.
2. Write the "Decisions" section: each important decision with its options, choice, reason and consequence.
3. Max 120 lines.
