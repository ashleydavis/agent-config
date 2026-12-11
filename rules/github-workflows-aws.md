# GitHub workflow rules for AWS

These rules apply when writing or changing GitHub Actions workflows that reach AWS. The rules in `github-workflows.md` apply as well.

- When the runner does not already have AWS profiles named after the accounts, the workflow sets them up before it calls the script: it gets credentials with `aws-actions/configure-aws-credentials` and writes profiles with the account names. The script never does this itself. The profile rule is in [aws.md](aws.md).
