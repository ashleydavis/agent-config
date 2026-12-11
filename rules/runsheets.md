# Runsheet rules

These rules apply when writing, reviewing or publishing a runsheet: the step-by-step procedure an operator follows to make a change, usually to production.

Also read and follow [documentation.md](documentation.md), [writing.md](writing.md), [communication.md](communication.md) and [banned-words.md](banned-words.md), which cover all docs and their wording, and [tickets.md](tickets.md), because runsheets create and link tickets. When the runsheet's steps run Terraform, also read [terraform.md](terraform.md). When they work with an AWS account, also read [aws.md](aws.md). For the order the change goes out in and how it is watched, also read [rollouts.md](rollouts.md).

## Sections

- Every runsheet has these sections in this order, so an operator finds the same thing in the same place in every runsheet. Leave out an optional section only when it would be empty.
  1. **Title:** the runsheet's name.
  2. **Supersede callout** (optional): when the runsheet replaces an older page, a blockquote saying so, with a link to the old page.
  3. **Intro:** one or two paragraphs on what the operator is doing and who acts. Procedure goes in the steps, not here, because an operator skimming the intro must not mistake it for the steps. Never open by comparing this runsheet to another; link related runsheets from Resources.
  4. **Scope:** a few short bullets saying what the runsheet covers. No examples, no PR links and no paragraph after the list, so it can be read at a glance.
  5. **Tickets:** each kind of ticket the procedure uses and what it is for. Never cite a completed ticket as an example of the procedure, because a reader copies it.
  6. **Repos:** the repositories the procedure touches, with links.
  7. **Tools** (optional): the tools and web pages the operator uses, with links.
  8. **Inputs:** the values that change from one run of the procedure to the next, such as the domain or the version. Later steps refer to these by name. Leave out values that are always the same, tickets (they are under Tickets) and things a step creates, such as the PR, because those are not known before starting.
  9. **Before release window:** preparation only.
  10. **During release window:** the production change.
  11. **After release window:** handoffs and follow-up work.
  12. **Done:** one short line telling the operator they are finished.
  13. **Rollback:** how to undo the production change, or a statement that it cannot be undone and what to do instead.
  14. **Resources** (optional): links to related runsheets and pages.

## Before, during and after the release window

- **Before release window:** code, PRs, reviews, approvals and rehearsals. No production change, so the preparation can happen at any time without risk. This is where the operator creates the change ticket, assigns it to a release window and submits it for approval. The operator never approves their own change ticket, because approval is a second person checking the change.
- **During release window:** production changes only: merges, deploys, destroys, smoke tests and DNS changes that are part of the live change. The section opens by saying the change ticket must be set to implementing before the operator goes on, then one sentence on what is already done and what this section does.
- **After release window:** customer handoffs, notifications and follow-up PRs that are not part of the live change.
- To decide where a step goes, ask whether it changes production traffic or production state. If it does, it goes in During. If it only prepares an approved PR, it goes in Before. If it only tells someone something afterwards, it goes in After.

## Steps

- Each step is a `### N. Short imperative title` heading. Number steps continuously across Before, During and After, so each step has one number that cannot be confused with another.
- When more than one role acts in the runsheet, tag each step heading with the role, such as `[OPERATOR]` or `[CUSTOMER]`, so each person can find their steps. Leave the tags out when one role does everything.
- One job per step, written as what the operator does, what they should see and when to stop.
- A step that runs a workflow has an **Inputs:** block. It lists the branch to run the workflow from as its own input, first, because running from the wrong branch is an easy mistake. Then it lists each workflow input, each with a link to the doc that says how to choose it.
- A step has an **Outputs:** line when the operator must note something from the run, such as a value in the run's Summary tab. Point at the Summary tab rather than pasting long logs.
- Write one path: the procedure the operator always follows. No skip conditions for optional paths and no Exceptions section, because every branch is a place an operator can take the wrong turn. When the runsheet has more than one required path, put the condition in the step heading in plain words, such as `(Conversion only)`.
- When a step says to review a Terraform plan, put each expectation on its own nested bullet: what should change, whether it is updated in place or replaced, the add and destroy counts, and when to stop. Use plain words such as "updated in place, not replaced", not Terraform's line markers, because not every operator knows the markers.
- Put an example inside the step that uses it, and call it an example. Never write "worked example".
- A warning that changes how risky a step is goes in a blockquote straight under the step heading, so it is read before the step.
- Name a PR by the file or field it changes, such as "the `all.tfvars` PR", so the operator can find it.

## Ticket lines

- Each step that produces something to record, such as a PR, a workflow run or a handoff, has a **Ticket:** line saying where to link it, worded as `Link to <thing> from <ticket>.` A record on the ticket is how others see what was done.
- Link the GitHub Actions run, never the tool used to start it, because the run is the record of what happened.
- When a step covers many units, a short note per batch on the change ticket, such as "deployed and tested", is enough.
- Before and After steps link to the product ticket. During steps link to the change ticket. When the change ticket is created, link it from the product ticket and the product ticket from it, so either one leads to the other.

## Evidence

- Only During steps, and a rollback, have an **Evidence:** line, because only the production change needs proof for the change ticket.
- Evidence is always screenshots, worded as "Screenshot of X", because a screenshot shows what the operator saw. When the step changes cloud resources, the evidence includes console screenshots of each changed resource and its details.
- Evidence is attached to the change ticket.

## What a runsheet does not do

- Rollback is the only place a runsheet may state a limit, and only a limit of what is possible, such as "a destroyed WebACL cannot be restored, because recreating it produces a new ARN". The operator has to know when there is no way back. Say it once and follow it with what to do instead.

## Wording

- Write "release window" in full every time, never "window" or "maintenance window", so there is one term for one thing.
- Write "change ticket", with the word "ticket", every time.
- Write "PR", not "pull request".
- Never use the runsheet words in [banned-words.md](banned-words.md), as well as the words banned everywhere.

## Superseding an older runsheet

- The new page opens with a callout saying it supersedes the old page, with a link to it.
- After the new page is published, edit the old page to add a callout linking to the new one, so a reader who lands on the old page finds the right one.
- When a runsheet is rewritten, make it simpler and automate more of it: fewer steps, and a script or workflow in place of any step an operator types out. Don't change anything else about the steps operators follow, because every difference that isn't needed is a chance for an operator to get a step wrong. Before the runsheet is used for real, check it against what was actually built by rehearsing it against a real completed change, not just by reading it.

## Publishing to Confluence

- Set the page title to the runsheet's name and publish the body from after the `#` title line, because Confluence shows the page title as a heading already, and the `#` line would show a second one.
- Never publish an HTML comment marked `DO NOT PUBLISH`, because it holds notes for the author.
- Put a table of contents macro at the top. It renders only when the body is sent as HTML, so after publishing markdown, fetch the page as HTML, add the macro and update the page as HTML. Open the page and check the table of contents renders, because a failed macro shows as literal text.
- To update a page that is already published, fetch its content and change only the parts that changed. Never publish it again from the markdown, because that removes the table of contents macro, badges, images and links added on the page.
