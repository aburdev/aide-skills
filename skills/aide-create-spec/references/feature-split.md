# Feature split

Use these rules to split the system into features.
Each feature later gets its own detailed spec from the `aide-create-feature` skill.

## What a feature is

1. A feature is one thing a user can do or see.
   It is never only technical work, such as "Set up the database" or "Build the API". The architecture step covers that.
2. A team can specify, build and test a feature on its own.
3. A feature is a few days to 2 weeks of work for one developer.
   If it is bigger, split it. If it is smaller (one button, one field), merge it with another feature.

## How to name a feature

1. Use a verb and an object, from the user's point of view: "Upload documents".
   Not "Document module" or "Upload service".
2. The name says what the user can do when the feature is done.
3. Use the same terms as the spec. If the spec says "project", do not call it "workspace" in the features.

## How to order the features

1. Put first the smallest set of features that makes the system work from start to end.
   Then the user can try the system early.
2. Then add features by value: the most useful first.
3. A feature comes after the features it depends on.

## Dependencies

1. Write a dependency only when a feature really needs another one. Example: you cannot report hours before users can log them.
2. Keep chains short. If each feature depends on the one before it, check if this is really true.
3. Do not make two features depend on each other. If they do, merge them or split them in a different way.

## How many features

1. A spec has 3 to 12 features.
2. If you have more than 12, the system is too big for one spec.
   Put the first phase in the table. List the next phases under "Out" in one line each.
3. If you have fewer than 3, the idea is a single feature. Tell the user to use `aide-create-feature` directly.

## Checks

Do these checks before you show the spec:

1. Each "In" item in the scope has at least one feature.
2. Each feature belongs to an "In" item in the scope. If not, remove the feature or add the item to the scope.
3. No feature is only "testing", "documentation", "refactoring" or "deployment".
   These are part of each feature.
4. No feature has details: no fields, no rules, no scenarios. `aide-create-feature` writes these.
5. No feature has technical words: no APIs, databases, services or screens.
