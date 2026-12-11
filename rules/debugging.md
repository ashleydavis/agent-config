# Debugging rules

When a process, job or container has been killed, or might have been, also read [oomkills.md](oomkills.md).

These rules apply when debugging, finding the cause of a problem or fixing a bug.

The human can explicitly ask to override any of these rules. When they do, follow the request and do not argue against it.

- Never claim a root cause is "confirmed" until it is proven by running tests. Reading code and reasoning about a failure produces a hypothesis, not a confirmation. Say "I suspect" or "my hypothesis is" until you have reproduced the failure and verified the fix by running the relevant tests.
- When fixing a bug, make the minimal working fix and do not overreach.
- When an attempted fix does not fix the problem, undo it before trying the next one. Otherwise failed attempts pile up in the final change, and no one can tell which part fixed the problem.
- Undo changes made only to test an idea about a bug once the root cause is proven, before writing the fix. The fix then holds only the fix, and leftover test changes cannot ship by mistake.
- When a request fails through several layers, such as a CDN, a function, a gateway and a service, send it to each layer directly, from the outside in, until the result changes. That layer is where to look, because logs at the outer layer often show only a generic error.
- To find which part of a config or input causes a failure, remove half of it, check, and repeat, recording each result. Then confirm the finding in a cut-down example that keeps only what the failure needs. Changing things at random gives results that cannot be repeated or explained.
- When something works in one place and fails in another, compare the two side by side before forming a theory. That can be two environments or regions, a working commit and a broken one, or the working directory and the last commit that worked. The differences between them are the shortest list of suspects. When there are many commits between them, use `git bisect` to find the first broken one.
- Before trying fixes for a problem that comes and goes, decide how it will be measured and record a baseline. Change one thing at a time, and drop an explanation that predicts a different pattern from the one seen. "It seems better" after a change is not a result, because the problem may simply not have happened yet.
- Before investigating with a repro of an issue, check that it fails the same way as the reported issue, with the same status and message. A repro that fails for some other reason, such as a mistake in its own setup, sends the investigation the wrong way.
- When an alert fires or an incident starts, check the cloud provider's health page for the affected region and services early, such as AWS Health, alongside your own graphs and logs. A failure on the provider's side looks like a fault in your own service, and checking early saves time spent looking for a cause in your own code or setup that isn't there.
- When investigating a problem, record each test in an experiment log as it is run: its purpose, the exact command and the result. Include tests that failed or showed nothing.
