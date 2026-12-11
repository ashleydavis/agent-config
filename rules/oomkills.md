# OOM kill rules

These rules apply when a process, job or container is killed for running out of memory or another resource, or might have been.

Also read and follow [debugging.md](debugging.md).

- When a job or container is killed, such as with exit code 137 or OOMKilled, check memory, the number of processes and disk space. Measure the peak memory of the whole process tree locally, including child processes such as Terraform providers, before changing limits. A Terraform "Plugin did not respond" error with exit code 1 usually means a provider process was killed, and `time -v terraform` does not count the providers' memory.
