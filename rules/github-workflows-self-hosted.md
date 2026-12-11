# Self-hosted runner rules

These rules apply when a GitHub Actions workflow runs on self-hosted runners, or the project has them.

Also read and follow [github-workflows.md](github-workflows.md).

- Where a project has self-hosted runners, consider running jobs that need cloud credentials or read remote Terraform state on them. Run jobs that need neither, such as `terraform fmt` or `terraform validate` with `init -backend=false`, on `ubuntu-latest`. When only part of a validation needs credentials, it can be split into an `ubuntu-latest` job for the static checks and a self-hosted job for the plan. Follow what the project already does.
- To inspect a runner's environment, such as its files, credentials or tool versions, add a temporary step with a long `sleep` on a branch and connect to the runner while it waits. The "Set up job" log gives the runner and machine names needed to find it. Remove the step before merging.
