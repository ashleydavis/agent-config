# AWS permissions rules

These rules apply when writing or changing AWS IAM policies.

The human can explicitly ask to override any of these rules. When they do, follow the request and do not argue against it.

- Give each statement a Sid that is the shortest name describing the set of changes its permissions make, such as `lambdas` or `createSecurityGroup`. The reasons and limits go in the comment, not the Sid.
- Add a `"Comment"` key to each statement only when the surrounding Terraform project has code that removes it before the policy is given to AWS. The comment says what the system needs to do that cannot be done without these permissions, and in a few words what they are limited to. It is clear, simple and concise. It does not name or restate the actions, explain how IAM works or tell the story of how it came to be. Put it straight after the Sid. Keep it up to date as the permissions change.
- Aim for least privilege. Grant only the actions the job needs, and scope each to the narrowest resources the action supports. Use `"Resource": "*"` only for an action that has no resource type, and say so in the Sid or comment.
- A role or runner that can create IAM roles or write IAM policies can give itself any permission. Never grant it that unless it is limited to `iam:PassRole` on roles created elsewhere, or to a permissions boundary it cannot remove. Report any role that already has it to the human.
- When adding IAM permissions to a role that exists in each environment, change development and staging only, unless the human asks for production too. Production changes need their own review and change process, and testing the permissions in development and staging first shows whether they are enough before production depends on them. When asked for production alone, bring it up to the permissions already added in development and staging.
