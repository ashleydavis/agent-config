# Shell script rules

These rules apply when writing or changing a shell script.

Also read and follow [coding.md](coding.md).

- Give every shell script `#!/usr/bin/env bash`, a `.sh` extension, `bash -n` run over it, the executable bit set and usage printed when it is run with no arguments.
- Give every shell script a name that shows what it does and what it does it to: `<verb>-<thing it acts on>.sh`, all lower case, words joined by hyphens, such as `build-image.sh` or `list-orphaned-repos.sh`.
  - The verb is the exact action, in the imperative: `build`, `test`, `publish`, `deploy`, `check`, `list`, `add`, `remove`, `restore`. Never a generic verb such as `run`, `do` or `manage`, and never a noun on its own.
  - A script that tests something is named `test-<thing tested>.sh`.
  - A script that undoes another script's change is a separate script, named for what it does, such as `restore-saved-policies.sh`.
  - Leave ticket numbers out of the name, leave environment names out unless the script only works for that environment, and never use words such as `script`, `helper` or `utils`.
  - The script's markdown file has the same name with `.md` in place of `.sh`.
- Every new shell script comes with a markdown file beside it, named after the script, covering what it is for, how it is invoked and what each argument means. Keep it current. When you edit an existing shell script that has no such file, add one. Do not add one for existing shell scripts you are not touching.
- A script or tool that writes its results to a file prints that file's path when it finishes. Otherwise the reader has to search for the output, or may open an older file from an earlier run.
- A script that runs another command, for example to time it or record its memory use, exits with that command's exit code. Callers can then use the wrapper in place of the command, for example `record-memory-usage.sh -- terraform apply || exit 1`, and a failure is not hidden as a success.
- Before deleting many things at once, such as workflow runs, files or cloud resources, write the list of what will be deleted to a file, check it, then delete from that file. The deletion then removes exactly the items that were checked. A filter that matches more than expected is caught before anything is lost.
- Do not write tests for shell scripts, however you can and should manually test every shell script you create or edit.
