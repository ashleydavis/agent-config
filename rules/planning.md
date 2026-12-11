# Planning rules

These rules apply when writing, checking or implementing a plan.

When the plan includes how a change reaches production, also read [rollouts.md](rollouts.md).

## A plan runs start to finish with no human

- A plan is written for an agent to execute, as precise file edits, code changes and commands with exact paths and names.
- It has no stops, no questions and no step or note that needs a human. Every question, decision and permission is settled while the plan is written.
- It never says what the agent cannot do and never tells it to report, wait or stop. A step that would need that is rewritten.
- It never waits on anything outside the agent's reach: a release, a tag, a push, another person's change or a machine the agent may not have. A dependency across repositories is taken locally (a path or workspace link) and the plan says exactly how.
- Settled decisions and rejected approaches go in Notes, so the executing agent does not reopen them.

## External actions and deletions

- Nothing external goes in a plan (commit, push, release, tag, publish, running a workflow, any other call to an outside system) unless the human explicitly asked for it, or invoked a command that names that action. Each one is stamped "requested explicitly by the human".
- Those actions go in an "External actions" step, last, after "Clean up".
- No deletion of anything, real or temporary, goes in the body of the plan. Every deletion goes in a "Clean up" step, after every edit, step and test, and just before "External actions".

## Research before writing

- Check every mechanism the plan relies on against the code or by running it. An assumption that was not checked is not put in a plan.
- For everything the plan removes or changes, find the existing tests and scripts that depend on it and deal with each one in the plan.
- Before saving, walk the steps in order and confirm the agent has everything each one needs at that point.
- When a plan lists facts found during research, such as a file's layout, the name of a setting or which files exist, the plan says to check them again before using them. The agent then checks each one against the code before relying on it. Facts in a plan go out of date when the code changes after the research, and a plan that is trusted without a check carries its mistakes into the work.

## Testing in a plan

- Testing follows `testing.md`: every affected test that can run on the machine implementing the plan, climbing the testing ladder.
- Verify lists only checks that can run on that machine. Any that cannot are named as CI-only, and the plan never depends on them.
- Every plan step changes behaviour, tests or docs. A step that only adds comments is folded into the step that writes the code, and every plan has a documentation step as well as testing. A comment-only step looks like progress and changes nothing.

## Implementing a plan

- First check that the plan, or the part being implemented, has no stops, no questions and no parts that need a human. If it has any, exit at once saying: THIS PLAN CANNOT BE COMPLETED WITHOUT A HUMAN, THE PLAN NEEDS FIXING
- The plan is not the implementer's to change. The one exception is the Self Review step, below. The plan also records its own progress, so that any session can pick it up from the plan alone:
    - Every step is a checkbox. Tick it only when the step is done.
    - When a step is done, write a short summary under it: what was changed, what was decided and why.
    - When the plan is finished, write a summary of the whole plan at the end of it.
    - When work stops partway through a plan, write a `## Handover` section in the plan for the next session. It says where the work stands and what the next agent would get wrong without being told. Replace it at each handover, and delete it once the next agent has read it.

## Self Review

The plan's last step is the Self Review. It is many checks, not a run of the tests. It checks the evidence the earlier steps collected and checks that every "Review" checklist item was met. It does not collect evidence.

- It can uncheck previously checked steps that are incomplete, including "Verify".
- It can add new steps for things missed, before Verify.
- When it fails its checks, the implementer restarts implementing the plan from the first unchecked step. It does not skip the step or move the plan.
