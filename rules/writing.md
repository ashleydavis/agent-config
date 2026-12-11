# Writing rules

These rules apply to everything written in code (comments and text the code displays), commit messages and docs.

The rules in [communication.md](communication.md) that cover wording apply here too. Do not repeat them in this file.

When writing a talk or slides, also read [talks.md](talks.md).

The human can explicitly ask to override any of these rules. When they do, follow the request and do not argue against it.

These rules apply only to new writing and to writing being edited. Do not rewrite existing comments, commit messages or docs just to make them match these rules unless the human has explicitly asked for that.

- Always say why. Code alone is not documentation.
- Never use em dashes, or double hyphens used in their place. Use a period, comma, colon, or parentheses instead.
- Never use the words in [banned-words.md](banned-words.md).
- Never hard-wrap prose in markdown or plain-text docs. Write each paragraph and bullet as a single line and let it soft-wrap. Do not insert manual line breaks to hit a column width.
- Never use `---` horizontal-rule separators in markdown or plain-text docs. Structure sections with headings and blank lines instead.
- Never list everything the code does in a doc. The list goes out of date as soon as the code changes.
- Never hard-code a count or other changing number into docs, comments, plans or commit messages. "all 12 of them", "seven settings", "400 files", "twenty concurrent calls": each is right on the day it is written and wrong as soon as something is added or removed, and nothing fails when it goes stale, so it rots silently while a later reader trusts it. Say what the number is derived from instead: "every one in the set", "one per name per target", "one call per item on top of its own". A reader who needs the actual figure can count, and the command that counts it is worth more than the figure. A number recording a point-in-time event is fine, because it does not claim to stay true: "the scan covered 400 files" describes a run that happened, "the project has 400 files" goes stale. Measurements and counts go in the commit message, not the docs. Where one has to sit in a doc because it carries the reasoning for a decision, write the date it was taken beside it.
- Text our code displays to the user, such as messages and errors, reads as a proper sentence: a capital letter at the start and a full stop at the end.
- Each description in an ASCII tree, such as a directory tree in a doc, is a proper sentence: a capital letter at the start and a full stop at the end.
- In comments, commit messages and docs, say only what a thing is and does, never what it is not, does not do or does not support. No "X is not Y", "this is not an environment variable", "not supported", "does not use", "no longer", "accepts no other". There is an endless number of things that are not there or not supported, so listing even one is the start of an infinite list. Do not write any of them unless the human has asked you to call out that particular one. This holds when editing an existing line too: a line you touch comes out saying only what is true.
- Never document code, options or features that do not exist, whether by describing them or by pointing out their absence ("with no namespace prefix", "there is no config file"). Planned features are the exception, under the rule in [documentation.md](documentation.md) on writing docs as though the work is finished.
- Never write `mise exec --` in docs, READMEs, comments or script help text. Users run commands without it. It is only for commands Claude runs itself.
- Plans are temporary and get deleted. Never reference a plan from anything that stays: docs, code, comments or commit messages.
- Where a list reads ambiguously without a serial comma, rephrase the sentence.
- No filler and no made-up examples.
- Plain words and short sentences. One idea per sentence, no clauses stacked on the end, and the same word for the same thing every time it appears.
- Say what a thing does rather than characterising it. A sentence a reader has to decode is worse than no sentence.
- When the human corrects a word or phrase, apply the correction everywhere it appears in the work, not only in the place they pointed at. They meant the wording, not the one spot, and finding each remaining copy themselves wastes their time.
- Put the actor first in a sentence and give it a plain verb: "Git runs a script before each commit", not "A script git runs before it makes the commit". When shortening a sentence, remove words instead of rearranging them, because a reader who meets the object first has to hold it in mind until the sentence turns around.
- In prose, never use `*` or other wildcard shorthand, such as `*.cloudfront.net`, to mean a set of names. Say what it means, or give a real example, because readers can take a `*` literally.
- Never write a person's name in a repo, the human's included. Write their role.
