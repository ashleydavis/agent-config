# Terraform rules

- When giving the human a `terraform force-unlock` command, add `-force`, so they do not have to type `yes` to confirm it.
- Do not use `-chdir` unless the human has requested it. Use of that argument usually seems like a hack.
