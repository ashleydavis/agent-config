# Workflow rules

These rules apply when starting, rerunning or restarting a CI workflow run (for example a GitHub Actions run).

The human can explicitly ask to override any of these rules. When they do, follow the request and do not argue against it.

- To test a fix, start a new workflow run. Never re-run an old run ("Re-run failed jobs" or "Re-run all jobs"): it runs the same commit as before, without the fix, so its result says nothing about whether the fix works.
