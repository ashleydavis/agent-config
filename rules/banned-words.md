# Banned words

These words are banned in everything the agent writes: replies, code, comments, commit messages and docs. Each entry says what to write instead.

## Everywhere

- "shape". Say what you actually mean: "not a plain object", "laid out like", "how the curve grows", "what most of these tests need".
- "gate", "gated", "gating", "gates on" and "ungated". Say what the code does and what it does it to: "waits for the modal to finish loading", "runs only the suites whose files changed", "blocks until the device is on the bridge", "refuses to start when no emulator is attached". "Gate" names none of those, so a reader has to already know which one is meant, and it hides whether the thing waits, skips, blocks or refuses.
- "stand-in", "stand in", "stands in" and "standing in". Say "mock" for a test double, or name the thing: "the mock CloudFront server", "a mock `aws` command".
- "by hand". Say what the reader does instead, or what it is done without: "without the command", "yourself", "from the Actions tab".
- "pin", "pins", "pinned" and "pinning" for a version. Say "lock" and "locked": "locked in `mise.toml`", "locks Zig to an exact version".
- Speech verbs for code, programs and messages: "says", "tells", "answers", "asks", "talks to" and the like. Name the operation: "sends", "calls", "returns", "posts", "writes".
- "nothing" and "nobody" in docs. Name the thing that is absent: "no call reached it", "no list refers to it".

## Claims of credibility

- Never claim credibility for a statement. Banned words: "honest", "honestly", "straight", "straightforward", "plain", "plainly", "frank", "frankly", "candid", "candidly", "truthfully", "genuinely", "really", "actually", "clearly". Banned openers, including as a heading: "to be honest", "being straight about this", "in plain terms", "let me be clear", "the truth is", "to be fair", "if I am being honest". Anything else that advertises the reliability of what follows is banned too, whether or not it appears in this list. Delete the framing and give the information: "The type check alone would have fixed it" needs nothing in front of it. Advertising one sentence as the reliable one implies the rest were not, which is the doubt the framing was meant to remove. The technical senses of these words are fine and are not what this is about: "plain object", "plain-text file", "a plain description".

## Runsheets

These apply in runsheets (see [runsheets.md](runsheets.md)). Each is a metaphor that hides what happens or a term only some readers share.

- "cutover": name the step, such as the merge, the deploy or the DNS change. For a version update, say "version bump".
- "fleet": name the things, such as "the distributions".
- "blast radius": say which things the change affects.
- "rollout": say "the change" or name the step.
- "flips": say "changes".
- "retargeted": say "pointed at" or "updated to".
- "ask" as a noun: name the thing, such as the request, the comment or the PR.
- Nicknames are banned. Instead of a nickname, write what the plan, step or resource is.
