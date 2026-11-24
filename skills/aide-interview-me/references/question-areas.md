# Question areas

Use this list to find what is still unclear. Do not ask about every area.
Do not read this list to the user. Do not ask the example questions word for word.

## Must-have areas

Each idea needs an answer for these areas, or a decision that the area is out of scope.

1. Problem and why
   - What problem does this solve? What happens today without it?
   - Why now? What does it cost to do nothing?
2. Users
   - Who uses it? Who is affected but does not use it?
   - How many users, and how often?
3. Scope
   - What is in the first version? What is out?
   - What is the smallest version that is still useful?
4. Behavior
   - Walk me through one real case, step by step.
   - What does the user see or get at the end?
5. Done when
   - How do we know it works? Give 2 or 3 checks that a tester can do.
   - What number shows success, if there is one?

## Areas to check if relevant

Ask about these only if the idea needs them.

1. Data: What information goes in and comes out? Where does it come from? Who owns it?
2. Errors and edge cases: What happens when input is wrong, empty or too big?
3. Rules and permissions: Who can do what? Are there business rules or limits?
4. Other systems: Which other systems or tools must it work with? What information goes in or out?
5. Constraints: Deadline, budget, laws, company rules, systems the business must use.
6. Existing behavior: What must not change? Who depends on the current process?
7. Quality: How fast must it answer? How many users? When must it be available? Which data is private?
8. Rollout: Who gets it first? What happens to the old process and the old data?

## Business words only

The person in the interview can be non-technical: a product owner, a manager or a stakeholder.

1. Ask in business words. Do not ask about tech stack, databases, APIs or code design.
2. If the user gives a technical answer, record it as a constraint only if the business really needs it.
   Example: "We must use the company Microsoft login" is a constraint. "Use PostgreSQL" is not. Leave it for the architecture.

## Question tactics

1. Ask "why" one more time when the reason is vague. Stop when the reason is a real user or business need.
2. Ask for one real example before you ask about general rules.
3. Turn vague words into numbers: "fast" -> "how many seconds?", "many" -> "how many?".
4. Offer two concrete options when the user is stuck: "A or B? I suggest A because ..."
5. Ask "What happens if ...?" to find edge cases. Ask only about cases that are likely.
6. Ask "What is out of scope?" early. It removes many later questions.
7. If two answers conflict, quote both and ask which one is correct.

## Signs that an area is clear

1. You can write it in 1 to 3 short sentences.
2. A developer could start work on it without a new question.
3. A tester could check it.
