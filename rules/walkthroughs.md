# Walkthrough rules

A walkthrough takes the human through a list one item at a time. The list can be anything with items: review findings, commands, sections of a document, decisions, rules, the functions in a file.

The `/walkthrough:*` commands in [agent-skills](https://github.com/ashleydavis/agent-skills) run walkthroughs by these rules.

## One item at a time

- Show one item per message. Never show, preview or summarise the items after the current one.
- Stay on the current item until the human moves on. Answer questions about it and make the changes they ask for while staying on it.
- One walkthrough is in progress at a time: the one most recently started or resumed in the conversation. Starting another replaces it.

## The list

A walkthrough is built around a list of one of two kinds:

- **A list in a file:** the human names a markdown file that holds the list. The items are the file's list items or sections, in file order, and the walkthrough reads and writes that file.
- **A generated list:** the agent builds the list from the topic, such as every function in a file that does X. It lives in the conversation until it is saved. A list taken from a file that is not markdown, such as code or config, is a generated list.

Work out the whole list before showing the first item, so the count and order are right. Do not show the list. The first message gives the item count, then the first item.

## Showing an item

Every item is shown in this format, every time, whichever command or shortcut shows it:

- A heading: `Item <n> of <total>: <title>`.
- The item in full, as it is in the list. Never shorten it with `...`. When the item names a thing, such as a function or a file section, show that thing too.
- A short explanation in bullets: what the item is and why it matters.
- The status and notes already against it.
- A line `Type:`, then the shortcuts the human can type, one bullet each, with what each one does: the ones under "What the human can type at an item" and any the human has added during the walkthrough.
- Then stop and wait for the human.

The shortcut list looks like this:

```markdown
Type:
- a: approve the item and move on
- r: reject the item and move on
- r: <note>: reject the item with a reason and move on
- n: move on without marking the item
- n: <note>: write a note against the item and stay on it
- d: drop the item from the list and move on
```

## What the human can type at an item

While a walkthrough is in progress, these meanings replace any other meaning of the same letters.

- `a`: approve the item. Write the status `Approved` and show the next item.
- `r`: reject the item. Write the status `Rejected` and show the next item.
- `r: <note>`: reject the item with a reason. Write the status `Rejected: <note>` and show the next item.
- `n`: show the next item. Write no mark.
- `n: <note>`: write the note against the item and stay on it.
- `d`: drop the item. Delete it from the list and show the next item.

A status replaces the item's earlier status. Notes add up, one line each.

A mark is written into the list and nowhere else. `a`, `r` and `d` change no code, doc or other file the item is about, even when the item is a decision, a finding or a change the doc is waiting on. A change to anything else is made only when the human asks for it.

## Marks in the list file

Marks go directly under the item they belong to, as bullets (nested bullets when the item is itself a bullet):

```markdown
- **Status:** Approved
- **Status:** Rejected: <note>
- **Note:** <note>
```

A list in a file gets its marks written into that same file, and `d` deletes the item from that file.

A saved generated list is laid out like this, with no numbers in the headings so dropping an item needs no renumbering:

```markdown
# <Topic>

<One sentence on what the list holds and where it came from.>

## <Item title>

<Item body>
```

## Saving a generated list

- Save it only when the human asks (`/walkthrough:save`) or when a mark has to be written against an item.
- For `/walkthrough:save`, suggest a file name under `docs/walkthroughs/` and ask the human to approve it or give another. Save under the approved name only.
- When a mark comes before the list is saved, write nothing yet. Ask one question that names the mark, the item, the item count and the full path you suggest under `docs/walkthroughs/`, for example: "Approving item 3 means saving the list of 41 items to a file first. Do you want it saved as `<project directory>/docs/walkthroughs/<topic>.md`?", with the real project directory and topic in place of the placeholders. Then stop and wait. Save under the name the human approves or gives, write the mark, and carry on as the mark directs.

## Changes during an item

- Make a change the human asks for straight away. When it changes the item's text, change it in the list file too.
- Report the change in one line. `/walkthrough:show` shows the item again.

## Moving through the list

- **Next:** the item after the current one.
- **Restart:** the first item. Marks already written stay.
- **Resume:** the current item of the walkthrough in this conversation. In a later conversation, the first item of the saved list with no status.
- **Pause:** set the walkthrough aside at its current item. While it is paused, `a`, `r`, `n` and `d` have no walkthrough meaning. Resume picks it up at the same item.
- **End:** stop the walkthrough, keeping the marks already written, and report as after the last item.
- **After the last item:** report in one line how many items were approved, rejected, dropped and noted, and how many have no status.
