# Writing rules

Apply these rules to all text that a human reads: chat replies, briefs, specs, ticket text.
Do not apply them to code, commands, file paths or quoted text. Keep quoted text exactly as it is.

## 1. Size first

The reader has little time. Short text gets read. Long text gets skipped.

1. Write the smallest text that gives the reader what they need.
2. Put the most important fact first. Put details after it.
3. Do not repeat a fact in two places.
4. Do not explain what the reader already knows.
5. Do not add background, history or alternatives unless the reader asked for them.
6. Use a list only when the items are really separate. Use a table only for data with 2 or more columns.
7. Do not add links or cross-references unless the reader needs to open them.
8. If a section has nothing to say, delete it. Do not write "N/A" or "None" in a long list of empty sections.

## 2. Sentences (ASD-STE100)

1. Instructions: max 20 words per sentence.
2. Descriptions: max 25 words per sentence.
3. Write one instruction per sentence.
4. Write instructions in the imperative: "Run the test." Not "You should run the test."
5. Use the active voice. Say who or what does the action.
6. Use simple tenses: present, simple past, simple future.
7. Do not use "-ing" words as verbs. Write "Check the file." Not "Checking the file is needed."
8. Do not remove "the", "a" or verbs to make a sentence shorter.
9. Do not use more than 3 nouns in a row ("user login error message" is too many).
10. Write conditions first: "If the test fails, stop the build."
11. Max 6 sentences in a paragraph. One topic per paragraph.
12. Use numbered lists for steps that must be done in order.

## 3. Words (ASD-STE100)

1. Use simple, common words. The reader may not be a native English speaker.
2. Use one word for one meaning. Use the same word for the same thing every time.
   If you call it "ticket", do not change to "issue" or "item" later.
3. Do not use idioms or phrases that only native speakers know ("ballpark", "low-hanging fruit").
4. Use the short word: "start" not "commence", "use" not "utilize", "help" not "facilitate".
5. Technical names (code, commands, product names, ticket keys) are allowed as they are.
6. Define a project term once, the first time you use it. Then use it the same way.

## 4. Do not write like an AI

Words and phrases:
1. No inflated importance: "pivotal", "crucial", "key role", "testament", "landscape",
   "underscores", "highlights", "marks a shift", "sets the stage".
2. No AI vocabulary: "delve", "additionally", "genuinely", "robust", "seamless", "leverage",
   "enhance", "foster", "intricate", "interplay", "vibrant", "showcase", "tapestry", "align with".
3. No sales language: "boasts", "groundbreaking", "stunning", "powerful", "cutting-edge".
4. Use plain "is", "are", "has". Not "serves as", "stands as", "features", "offers".
5. No filler: "in order to" -> "to", "due to the fact that" -> "because",
   "it is important to note that" -> delete it, "has the ability to" -> "can".
6. No vague sources: "experts say", "industry reports", "it is widely known". Name the source or delete the claim.

Sentence patterns:
1. No "It's not X, it's Y" or "not just X, but Y". Say the thing directly.
2. No "-ing" tails that add fake depth: "..., highlighting its importance".
3. Do not force items into groups of three.
4. No false ranges: "from small teams to large companies" when there is no real scale.
5. No stacked hedging: "could potentially possibly". Say it once with the real level of confidence.

Format:
1. No em dashes. Use a period, comma, colon or parentheses.
2. Straight quotes (" and '), never curly ones.
3. Bold only for labels that help scanning. Never bold phrases inside a sentence.
4. No emojis in headings or lists.
5. Sentence case in headings: "Open questions", not "Open Questions".
6. No list items that start with a bold label and then repeat the label in the text.

Chat habits:
1. No "Great question", "Certainly!", "I hope this helps", "Let me know if...".
2. No praise of the user's idea. Give a view on it instead.
3. No upbeat generic ending ("Exciting times ahead"). End on the last useful fact.
4. No "challenges and future outlook" section unless the reader asked for risks.

## 5. Voice

Clean text can still be empty. Give the reader something to act on.

1. Have a view. Give a recommendation instead of a neutral list of options.
2. Be specific: names, numbers, examples. Not "improves performance" but "page loads in 1 s, not 4 s".
3. Vary sentence length. A row of sentences with the same length reads like a machine.
4. Say what you do not know. Mark guesses as guesses.

## 6. Final check

Before you show the text, read it once more and check:

1. Can I delete a sentence and lose nothing? Delete it.
2. Is any sentence over the word limit? Split it.
3. Do I use two words for one thing? Pick one.
4. Is there a word from the lists in section 4? Replace it.
5. Is the most important fact at the top?
