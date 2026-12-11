# Production rollout rules

These rules apply when planning how a change reaches production: the order it goes out in, how it is watched, and how something is removed.

Also read and follow [planning.md](planning.md). When the rollout has a runsheet, also read [runsheets.md](runsheets.md).

- When removing something that is expensive to bring back, such as a site, a DNS name or a database, do it in two steps. First stop it being used in a way that can be undone, for example by removing the name that points at it while keeping the resource. Destroy it only after a waiting period, long enough for anyone affected to notice and for restoring it to still be easy. A resource destroyed at once can come back with a different address, and its certificates or data may have to be set up again.
- Roll a production change out in stages, not all at once:
    - When a change goes to many targets, order them by risk: a test target first, then the targets where a problem would hurt least, and the most important ones last.
    - When a change to one service can be split by traffic, send a small share of traffic to the new version first, as a canary, and raise the share in steps. Tools such as ArgoCD Rollouts do this.
    - When switching traffic from an old system to a new one, keep the old one running until the new one has carried full traffic without problems, so traffic can be switched back.
- Between each stage, watch the error rate and response times against their usual levels, and say beforehand what level means stop. When they get worse, stop the rollout and switch back. A problem then shows up where it does the least harm, and is caught before it reaches everything.
- Before a change to production, check it and refuse to go ahead unless:
    - What is live still matches what was last recorded, so a change someone else made is never written over.
    - The inputs are well formed, and the change touches only what it is allowed to.
    - No other change is running on the same target.
    - Anything it depends on, such as a certificate or a DNS record, is ready.
- After the change, run a smoke test that makes the same requests real users make, and don't count the change as finished until that passes. When the smoke test fails, stop and alert a person.
- When a tool or workflow makes the change, it runs these checks itself. A check before the change stops a bad change before it does harm. The smoke test after it proves the change works, not just that it applied without errors.
- Before a production change, record a baseline: look at the graphs of error rate and response times for each affected region, and note their usual levels. During the change, run a loop that calls a health check endpoint a few times a second and prints the time beside each result, for example:

    ```bash
    while true; do
      echo "$(date): $(curl -s https://<host>/healthcheck)"
      sleep 0.2
    done
    ```

- Compare the graphs after the change with the baseline. Without a baseline, nobody can tell whether a level after the change is normal. The probe shows whether there was any downtime, and exactly when.
- Every change going to production has a ticket that says what could go wrong and how likely it is, how the change will be tested before and after, and release notes in plain words for the people affected. Two people are present when the change is made. When the risk or the effect of a change isn't understood, don't make it until it is. Writing down the risk and the test plan first makes someone think them through before anything changes, and a second person catches mistakes the first one misses.
- Before a manual change to shared infrastructure, save a full inventory of the affected resource type to a file. After reverting the change, take the inventory again and diff it against the first. Anything removed by accident shows up as a line to put back.
