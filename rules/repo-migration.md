# Repo migration rules

These rules apply when one repo is built from another, such as a port to another language or a move to new code, and changes made to the source repo have to be brought into it.

- Record the full hash of the last source commit brought in at one fixed place in the target repo, such as a table in its docs. Update it with every change that brings commits in, so the target always names the source commit it matches.
- Check the working tree is clean with `git status --short` before starting.
- Get the source without adding a remote: `git fetch <source-repo-url> main`, which leaves it at `FETCH_HEAD`, or a clone in the project's `tmp/`.
- List the commits to bring in, oldest first: `git log --reverse --topo-order --no-merges --format=%H <last-hash>..<newest>`. Bring in only commits on the source's main branch, checked with `git merge-base --is-ancestor <hash> <newest>`. When there are none, report that the target is up to date and stop.
- `--no-merges` skips merge commits, because their changes are in the commits they merge. A merge that resolved a conflict with edits of its own still needs them brought in: `git show --remerge-diff <merge-hash>` shows them. Bring them in with the commit that follows the merge in the list.
- Keep a written map from source paths to target paths in the target repo's docs, and use it for every change. A new source file gets a new target file at its mapped path.
- Keep a written list of everything left out on purpose and every intended difference from the source, with the reason for each. Never bring in a change to something left out: report it as left out.
- When each source commit needs a target commit of its own, take them in order. For each one: read it with `git show <hash>`, make the same change using the map, write its hash into the recorded place, run the checks and fix any failure, then commit with `git commit -C <hash>`, which copies the message, description and author. A commit with no equivalent still gets a commit that only updates the recorded hash, so the order and the messages stay in step.
- Otherwise bring the whole range in as one change: read `git diff <last-hash>..<newest>` for every mapped path, make the changes, then run the checks and fix every failure. Update the recorded hash only when every check passes, and leave the change uncommitted.
- Update the target's docs for every change in behaviour.
- End with a table: one row per source commit, with its hash, the target change and what was brought in or why nothing was. Then the results of the checks.
